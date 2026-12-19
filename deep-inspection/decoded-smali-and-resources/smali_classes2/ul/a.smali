.class public final Lul/a;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/sec/android/app/launcher/taskbar/RemovePairAppsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/android/app/launcher/taskbar/RemovePairAppsActivity;I)V
    .locals 0

    iput p2, p0, Lul/a;->e:I

    iput-object p1, p0, Lul/a;->h:Lcom/sec/android/app/launcher/taskbar/RemovePairAppsActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget-object v1, p0, Lul/a;->h:Lcom/sec/android/app/launcher/taskbar/RemovePairAppsActivity;

    iget p0, p0, Lul/a;->e:I

    packed-switch p0, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    packed-switch p0, :pswitch_data_1

    goto :goto_0

    :pswitch_1
    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    goto :goto_1

    :goto_0
    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    :goto_1
    return-object v0

    :goto_2
    packed-switch p0, :pswitch_data_2

    goto :goto_3

    :pswitch_2
    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    goto :goto_4

    :goto_3
    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    :goto_4
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_2
    .end packed-switch
.end method
