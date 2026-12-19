.class public final Lq4/d;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/android/homescreen/settings/AboutPageActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/android/homescreen/settings/AboutPageActivity;I)V
    .locals 0

    iput p2, p0, Lq4/d;->e:I

    iput-object p1, p0, Lq4/d;->h:Lcom/android/homescreen/settings/AboutPageActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 7

    iget v0, p0, Lq4/d;->e:I

    iget-object p0, p0, Lq4/d;->h:Lcom/android/homescreen/settings/AboutPageActivity;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lq4/c;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lq4/c;-><init>(Lcom/android/homescreen/settings/AboutPageActivity;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :goto_0
    const/4 v0, 0x0

    const-string v1, "com.sec.android.app.launcher.prefs"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
