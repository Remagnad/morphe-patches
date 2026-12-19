.class public final Laa/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public final h:Ljava/lang/String;

.field public honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final i:I

.field public final j:I

.field public final k:I

.field public l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

.field public m:Ly9/b;

.field public n:Ld9/i0;

.field public o:Ljava/lang/ref/WeakReference;

.field public p:Lr9/h;

.field public final q:Laa/e;

.field public final r:[Landroid/text/InputFilter;


# direct methods
.method public constructor <init>()V
    .locals 3
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "samsung.honeyboard.honeyvoice.action.RECOGNIZE_SPEECH"

    iput-object v0, p0, Laa/g;->e:Ljava/lang/String;

    const-string v0, "samsung.honeyboard.honeyvoice.extra.LANGUAGE"

    iput-object v0, p0, Laa/g;->h:Ljava/lang/String;

    const/16 v0, 0x64

    iput v0, p0, Laa/g;->i:I

    const v0, 0x1f100

    iput v0, p0, Laa/g;->j:I

    const v0, 0x1f1ff

    iput v0, p0, Laa/g;->k:I

    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Laa/g;->o:Ljava/lang/ref/WeakReference;

    new-instance v0, Laa/e;

    invoke-direct {v0, p0}, Laa/e;-><init>(Laa/g;)V

    iput-object v0, p0, Laa/g;->q:Laa/e;

    const/4 v0, 0x1

    new-array v0, v0, [Landroid/text/InputFilter;

    new-instance v1, Laa/d;

    invoke-direct {v1, p0}, Laa/d;-><init>(Laa/g;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iput-object v0, p0, Laa/g;->r:[Landroid/text/InputFilter;

    return-void
.end method

.method public static final a(Laa/g;Landroid/content/Context;)V
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p0, "audio"

    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    new-instance p1, Landroid/media/AudioFocusRequest$Builder;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V

    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    invoke-virtual {v1, v0}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/AudioFocusRequest$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioFocusRequest$Builder;

    invoke-virtual {p1}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    move-result-object p1

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/media/AudioManager;->abandonAudioFocusRequest(Landroid/media/AudioFocusRequest;)I

    :cond_0
    return-void
.end method

.method public static c(Landroid/content/Context;)V
    .locals 3

    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    new-instance v0, Landroid/media/AudioFocusRequest$Builder;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V

    new-instance v2, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v2}, Landroid/media/AudioAttributes$Builder;-><init>()V

    invoke-virtual {v2, v1}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    invoke-virtual {v2}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioFocusRequest$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioFocusRequest$Builder;

    invoke-virtual {v0}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    move-result-object v0

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioFocusRequest;)I

    :cond_0
    return-void
.end method


# virtual methods
.method public final b()V
    .locals 2

    iget-object v0, p0, Laa/g;->l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->a()Z

    :cond_0
    iget-object p0, p0, Laa/g;->l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    if-eqz p0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->p:Laa/p;

    instance-of v0, v0, Laa/n;

    if-nez v0, :cond_1

    new-instance v0, Laa/n;

    iget-object v1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->e:Lo9/k0;

    invoke-direct {v0, v1}, Laa/n;-><init>(Lo9/r;)V

    iput-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->p:Laa/p;

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object p0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->p:Laa/p;

    invoke-virtual {p0, v0}, Laa/p;->b(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "InputUI"

    return-object p0
.end method
