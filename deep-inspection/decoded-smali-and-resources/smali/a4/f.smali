.class public final synthetic La4/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, La4/f;->a:I

    iput-object p2, p0, La4/f;->c:Ljava/lang/Object;

    iput-object p3, p0, La4/f;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 3

    iget v0, p0, La4/f;->a:I

    iget-object v1, p0, La4/f;->b:Ljava/lang/Object;

    iget-object p0, p0, La4/f;->c:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p0, Ljava/io/InputStream;

    check-cast v1, Ljava/lang/String;

    invoke-static {p0, v1}, La4/o;->c(Ljava/io/InputStream;Ljava/lang/String;)La4/b0;

    move-result-object p0

    return-object p0

    :pswitch_1
    check-cast p0, Lcom/airbnb/lottie/LottieAnimationView;

    check-cast v1, Ljava/lang/String;

    iget-boolean v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->s:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    sget-object v0, La4/o;->a:Ljava/util/HashMap;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "asset_"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v1, v0}, La4/o;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)La4/b0;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v1, v0}, La4/o;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)La4/b0;

    move-result-object p0

    :goto_0
    return-object p0

    :goto_1
    check-cast p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;

    check-cast v1, Landroid/content/Context;

    invoke-static {p0, v1}, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;->a(Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
