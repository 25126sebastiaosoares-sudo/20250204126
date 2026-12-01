from django.db import migrations, models
from django.db.models import F, Q


class Migration(migrations.Migration):

    dependencies = [
        ('portfolio', '0002_portfolio_lengkap'),
    ]

    operations = [
        migrations.AddField(
            model_name='project',
            name='is_featured',
            field=models.BooleanField(default=False, help_text='Projetu destake sei hatudu uluk iha pájina inisiu.', verbose_name='Projetu destake'),
        ),
        migrations.AddField(
            model_name='project',
            name='order',
            field=models.PositiveSmallIntegerField(default=0, help_text="Numeru ki'ik hatudu uluk.", verbose_name='Orden'),
        ),
        migrations.AlterModelOptions(
            name='project',
            options={'ordering': ['-is_featured', 'order', '-created_at'], 'verbose_name': 'Projetu', 'verbose_name_plural': 'Projetu'},
        ),
        migrations.AddConstraint(
            model_name='education',
            constraint=models.CheckConstraint(condition=Q(end_year__isnull=True) | Q(end_year__gte=F('start_year')), name='edukasaun_tinan_loos'),
        ),
        migrations.AddConstraint(
            model_name='experience',
            constraint=models.CheckConstraint(condition=Q(end_date__isnull=True) | Q(end_date__gte=F('start_date')), name='esperiensia_data_loos'),
        ),
        migrations.AddConstraint(
            model_name='skill',
            constraint=models.CheckConstraint(condition=Q(level__lte=100), name='abilidade_nivel_max_100'),
        ),
        migrations.AddIndex(
            model_name='skill',
            index=models.Index(fields=['category'], name='abilidade_kategoria_idx'),
        ),
        migrations.AddIndex(
            model_name='contactmessage',
            index=models.Index(fields=['is_read', '-sent_at'], name='mensajen_lee_data_idx'),
        ),
    ]
