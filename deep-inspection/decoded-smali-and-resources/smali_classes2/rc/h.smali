.class public final Lrc/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Luc/a;
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final o:Landroid/net/Uri;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lkotlinx/coroutines/CoroutineScope;

.field public final i:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final j:Ljava/lang/String;

.field public final k:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final l:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final m:Lkotlinx/coroutines/flow/Flow;

.field public final n:Lkotlinx/coroutines/flow/Flow;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "content://com.samsung.android.mcfds.HandoffProvider"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lrc/h;->o:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/recents/OverviewEventHandler;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 8
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v3, "context"

    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "overviewEventHandler"

    invoke-static {p2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "scope"

    invoke-static {p3, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "honeySystemSource"

    invoke-static {p4, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrc/h;->e:Landroid/content/Context;

    iput-object p3, p0, Lrc/h;->h:Lkotlinx/coroutines/CoroutineScope;

    iput-object p4, p0, Lrc/h;->i:Lcom/honeyspace/sdk/HoneySystemSource;

    const-string v0, "RecentscreenRepositoryImpl"

    iput-object v0, p0, Lrc/h;->j:Ljava/lang/String;

    const/4 v0, 0x1

    const/4 v2, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x6

    invoke-static {v0, v2, v6, v3, v6}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v4

    iput-object v4, p0, Lrc/h;->k:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {v0, v2, v6, v3, v6}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    iput-object v0, p0, Lrc/h;->l:Lkotlinx/coroutines/flow/MutableSharedFlow;

    new-instance v0, Lrc/e;

    invoke-direct {v0, p0, v6}, Lrc/e;-><init>(Lrc/h;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    iput-object v0, p0, Lrc/h;->m:Lkotlinx/coroutines/flow/Flow;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lrc/b;

    invoke-direct {v4, p2, p0, v6}, Lrc/b;-><init>(Lcom/honeyspace/recents/OverviewEventHandler;Lrc/h;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v7, 0x0

    move-object v0, p3

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move v4, v5

    move-object v5, v7

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    const/4 v2, 0x0

    new-instance v3, Lrc/d;

    invoke-direct {v3, p0, v6}, Lrc/d;-><init>(Lrc/h;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v0, Lrc/f;

    invoke-direct {v0, p0, v6}, Lrc/f;-><init>(Lrc/h;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    iput-object v0, p0, Lrc/h;->n:Lkotlinx/coroutines/flow/Flow;

    return-void
.end method

.method public static final a(Lrc/h;Landroid/os/Bundle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 13

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p2, Lrc/g;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lrc/g;

    iget v1, v0, Lrc/g;->m:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lrc/g;->m:I

    goto :goto_0

    :cond_0
    new-instance v0, Lrc/g;

    invoke-direct {v0, p0, p2}, Lrc/g;-><init>(Lrc/h;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lrc/g;->k:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lrc/g;->m:I

    const-string v3, ""

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, Lrc/g;->j:Landroid/content/Intent;

    iget-object p1, v0, Lrc/g;->i:Lkotlin/jvm/internal/z;

    iget-object v1, v0, Lrc/g;->h:Lkotlin/jvm/internal/z;

    iget-object v0, v0, Lrc/g;->e:Lrc/h;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v9, p0

    move-object p0, v0

    goto/16 :goto_8

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    const/4 p2, 0x0

    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    const-string v2, "packageNameArray"

    invoke-virtual {p1, v2}, Landroid/os/BaseBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_4

    :goto_1
    move-object p1, v5

    goto :goto_2

    :cond_4
    aget-object v2, v2, p2

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    :goto_2
    if-nez p1, :cond_5

    goto/16 :goto_7

    :cond_5
    new-instance v2, Lkotlin/jvm/internal/z;

    invoke-direct {v2}, Lkotlin/jvm/internal/z;-><init>()V

    new-instance v6, Lkotlin/jvm/internal/z;

    invoke-direct {v6}, Lkotlin/jvm/internal/z;-><init>()V

    const-string v7, "packageName"

    invoke-virtual {p1, v7}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    const-string v7, "className"

    invoke-virtual {p1, v7}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "deviceType"

    invoke-virtual {p1, v8}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v8

    const-string v9, "handoffByteData"

    invoke-virtual {p1, v9}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-virtual {p1, v9}, Landroid/os/Bundle;->getByte(Ljava/lang/String;)B

    move-result v10

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/Boxing;->boxByte(B)Ljava/lang/Byte;

    move-result-object v10

    goto :goto_3

    :cond_6
    move-object v10, v5

    :goto_3
    const-string v11, "senderName"

    invoke-virtual {p1, v11}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-virtual {p1, v11}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_8

    :cond_7
    move-object p1, v3

    :cond_8
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    iget-object v12, p0, Lrc/h;->e:Landroid/content/Context;

    if-eqz v11, :cond_a

    if-nez v8, :cond_9

    const p1, 0x7f130102

    invoke-virtual {v12, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_4

    :cond_9
    const p1, 0x7f130104

    invoke-virtual {v12, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_4

    :cond_a
    new-array v11, v4, [Ljava/lang/Object;

    aput-object p1, v11, p2

    const p1, 0x7f130103

    invoke-virtual {v12, p1, v11}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_4
    const-string v11, "if (TextUtils.isEmpty(se\u2026me, senderName)\n        }"

    invoke-static {p1, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, v6, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    iget-object p1, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    move-object v11, p1

    check-cast v11, Ljava/lang/String;

    if-eqz v11, :cond_b

    if-eqz v7, :cond_b

    const/4 v11, -0x1

    if-eq v8, v11, :cond_b

    move p2, v4

    :cond_b
    if-nez p2, :cond_c

    goto :goto_7

    :cond_c
    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast p1, Ljava/lang/String;

    invoke-static {v7}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_e

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_d

    goto :goto_5

    :cond_d
    new-instance p2, Landroid/content/Intent;

    const-string v8, "android.intent.action.MAIN"

    invoke-direct {p2, v8, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v8, "android.intent.category.LAUNCHER"

    invoke-virtual {p2, v8}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    new-instance v8, Landroid/content/ComponentName;

    invoke-direct {v8, p1, v7}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, v8}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const/high16 p1, 0x10200000

    invoke-virtual {p2, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string p1, "handoff"

    invoke-virtual {p2, p1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    if-eqz v10, :cond_f

    invoke-virtual {v10}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    invoke-virtual {p2, v9, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;B)Landroid/content/Intent;

    goto :goto_6

    :cond_e
    :goto_5
    move-object p2, v5

    :cond_f
    :goto_6
    if-nez p2, :cond_10

    :goto_7
    move-object v1, v5

    goto/16 :goto_a

    :cond_10
    new-instance p1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v8, Landroid/content/ComponentName;

    iget-object v9, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-static {v9}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v9, Ljava/lang/String;

    invoke-direct {v8, v9, v7}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v7

    const-string v9, "myUserHandle()"

    invoke-static {v7, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, v8, v7}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    iget-object v7, p0, Lrc/h;->i:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v7}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v7

    iput-object p0, v0, Lrc/g;->e:Lrc/h;

    iput-object v2, v0, Lrc/g;->h:Lkotlin/jvm/internal/z;

    iput-object v6, v0, Lrc/g;->i:Lkotlin/jvm/internal/z;

    iput-object p2, v0, Lrc/g;->j:Landroid/content/Intent;

    iput v4, v0, Lrc/g;->m:I

    invoke-interface {v7, p1, v4, v0}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_11

    goto :goto_a

    :cond_11
    move-object v9, p2

    move-object v1, v2

    move-object p2, p1

    move-object p1, v6

    :goto_8
    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz p2, :cond_13

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getLabel()Ljava/lang/CharSequence;

    move-result-object v0

    if-nez v0, :cond_12

    goto :goto_9

    :cond_12
    move-object v3, v0

    :cond_13
    :goto_9
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    if-eqz p2, :cond_14

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_14

    iget-object p0, p0, Lrc/h;->e:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v0, "context.resources"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v5, p0, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    :cond_14
    move-object v7, v5

    new-instance p0, Ltc/a;

    iget-object p1, p1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    move-object v8, p1

    check-cast v8, Ljava/lang/String;

    iget-object p1, v1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    move-object v11, p1

    check-cast v11, Ljava/lang/String;

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Ltc/a;-><init>(Landroid/graphics/drawable/Drawable;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, p0

    :goto_a
    return-object v1
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lrc/h;->j:Ljava/lang/String;

    return-object p0
.end method
