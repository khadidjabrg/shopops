import json
import os
import uuid
from datetime import datetime, timezone

import boto3

table = boto3.resource("dynamodb").Table(os.environ["TABLE_NAME"])
s3 = boto3.client("s3")
BUCKET = os.environ["BUCKET_NAME"]


def handler(event, context):
    msg = json.loads(event["Records"][0]["Sns"]["Message"])
    incident = {
        "id": str(uuid.uuid4()),
        "alarm": msg.get("AlarmName", "unknown"),
        "state": msg.get("NewStateValue", "unknown"),
        "reason": msg.get("NewStateReason", ""),
        "time": datetime.now(timezone.utc).isoformat(),
    }
    table.put_item(Item=incident)
    s3.put_object(
        Bucket=BUCKET,
        Key=f"incidents/{incident['id']}.json",
        Body=json.dumps(incident),
        ContentType="application/json",
    )
    return {"status": "ok", "id": incident["id"]}