.class public final Lcom/honeyspace/ui/common/util/AudioManagerUtil;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation


# instance fields
.field private final audioManager:Landroid/media/AudioManager;

.field private final context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/AudioManagerUtil;->context:Landroid/content/Context;

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Landroid/media/AudioManager;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/media/AudioManager;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/honeyspace/ui/common/util/AudioManagerUtil;->audioManager:Landroid/media/AudioManager;

    return-void
.end method


# virtual methods
.method public final playSoundEffectForDragAndDrop()V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/AudioManagerUtil;->audioManager:Landroid/media/AudioManager;

    if-eqz p0, :cond_0

    const/16 v0, 0x6a

    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->playSoundEffect(I)V

    :cond_0
    return-void
.end method
