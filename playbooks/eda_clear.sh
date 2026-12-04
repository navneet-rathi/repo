podman exec -it automation-eda-api aap-eda-manage shell -c "
from django.apps import apps
from django.utils import timezone
import datetime
AuditRule = apps.get_model('core', 'AuditRule')
cutoff = timezone.now() - datetime.timedelta(days=30)
deleted, _ = AuditRule.objects.filter(created_at__lt=cutoff).delete()
print(f'SUCCESS: Deleted {deleted} records permanently.')"