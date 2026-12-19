.class public final synthetic Lll/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/systemui/shared/system/InputChannelCompat$InputEventListener;


# instance fields
.field public final synthetic a:Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lll/b;->a:Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;

    return-void
.end method


# virtual methods
.method public final onInputEvent(Landroid/view/InputEvent;)V
    .locals 1

    sget v0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->q:I

    const-string v0, "this$0"

    iget-object p0, p0, Lll/b;->a:Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->b()Lcom/honeyspace/gesture/GestureInputHandler;

    move-result-object p0

    const-string v0, "ev"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/gesture/GestureInputHandler;->onInputEvent(ILandroid/view/InputEvent;)V

    return-void
.end method
