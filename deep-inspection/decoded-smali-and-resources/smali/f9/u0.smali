.class public final Lf9/u0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public A:I

.field public B:Ljava/lang/String;

.field public C:Ljava/lang/String;

.field public D:Ljava/lang/String;

.field public final E:Lcom/samsung/android/rubin/sdk/module/generalcollection/RunestoneCollectionApi;

.field public final e:Landroid/content/Context;

.field public final h:I

.field public final i:I

.field public final j:I

.field public final k:I

.field public final l:Ljava/lang/String;

.field public final m:Ljava/lang/String;

.field public final n:Ljava/lang/String;

.field public final o:Ljava/lang/String;

.field public final p:Ljava/lang/String;

.field public final q:Ljava/lang/String;

.field public final r:Ljava/lang/String;

.field public final s:Ljava/lang/String;

.field public final t:Ljava/lang/String;

.field public final u:Ljava/lang/String;

.field public final v:Ljava/lang/String;

.field public final w:Ljava/lang/String;

.field public final x:I

.field public final y:Ljava/lang/String;

.field public final z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf9/u0;->e:Landroid/content/Context;

    const/4 v0, -0x1

    iput v0, p0, Lf9/u0;->h:I

    const/4 v1, 0x1

    iput v1, p0, Lf9/u0;->i:I

    const/4 v1, 0x2

    iput v1, p0, Lf9/u0;->j:I

    const/4 v1, 0x3

    iput v1, p0, Lf9/u0;->k:I

    const-string v1, "sf-kwd"

    iput-object v1, p0, Lf9/u0;->l:Ljava/lang/String;

    const-string v1, "sfv"

    iput-object v1, p0, Lf9/u0;->m:Ljava/lang/String;

    const-string v1, "stv"

    iput-object v1, p0, Lf9/u0;->n:Ljava/lang/String;

    const-string v1, "ssv"

    iput-object v1, p0, Lf9/u0;->o:Ljava/lang/String;

    const-string v1, "kw"

    iput-object v1, p0, Lf9/u0;->p:Ljava/lang/String;

    const-string v1, "cid"

    iput-object v1, p0, Lf9/u0;->q:Ljava/lang/String;

    const-string v1, "co"

    iput-object v1, p0, Lf9/u0;->r:Ljava/lang/String;

    const-string v1, "apn"

    iput-object v1, p0, Lf9/u0;->s:Ljava/lang/String;

    const-string v1, "ao"

    iput-object v1, p0, Lf9/u0;->t:Ljava/lang/String;

    const-string v1, "lt"

    iput-object v1, p0, Lf9/u0;->u:Ljava/lang/String;

    const-string v1, "1"

    iput-object v1, p0, Lf9/u0;->v:Ljava/lang/String;

    const-string v1, "2"

    iput-object v1, p0, Lf9/u0;->w:Ljava/lang/String;

    iput v0, p0, Lf9/u0;->x:I

    const-string v1, "com.android.settings"

    iput-object v1, p0, Lf9/u0;->y:Ljava/lang/String;

    const-string v1, "com.samsung.android.scs"

    iput-object v1, p0, Lf9/u0;->z:Ljava/lang/String;

    iput v0, p0, Lf9/u0;->A:I

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/generalcollection/RunestoneCollectionApi;

    invoke-direct {v0, p1}, Lcom/samsung/android/rubin/sdk/module/generalcollection/RunestoneCollectionApi;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lf9/u0;->E:Lcom/samsung/android/rubin/sdk/module/generalcollection/RunestoneCollectionApi;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    :try_start_0
    iget-object v0, p0, Lf9/u0;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    iget-object p0, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getPackageVersion : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    return-object p0
.end method

.method public final b()V
    .locals 2

    iget-object v0, p0, Lf9/u0;->B:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lf9/u0;->C:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lf9/u0;->D:Ljava/lang/String;

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, Lf9/u0;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "context.packageName"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lf9/u0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lf9/u0;->B:Ljava/lang/String;

    iget-object v0, p0, Lf9/u0;->y:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lf9/u0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lf9/u0;->C:Ljava/lang/String;

    iget-object v0, p0, Lf9/u0;->z:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lf9/u0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lf9/u0;->D:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public final c()V
    .locals 3

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/state/RunestoneStateApi;

    iget-object v1, p0, Lf9/u0;->e:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/samsung/android/rubin/sdk/module/state/RunestoneStateApi;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/samsung/android/rubin/sdk/module/state/RunestoneStateApi;->getRunestoneState()Lcom/samsung/android/rubin/sdk/common/result/ApiResult;

    move-result-object v0

    instance-of v1, v0, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$SUCCESS;

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Lcom/samsung/android/rubin/sdk/common/result/ApiResult;->toSuccess()Lcom/samsung/android/rubin/sdk/common/result/ApiResult$SUCCESS;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$SUCCESS;->getData()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.samsung.android.rubin.sdk.module.state.model.RunestoneState"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneState;

    invoke-virtual {v0}, Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneState;->component1()Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneEnableCondition;

    move-result-object v1

    invoke-virtual {v0}, Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneState;->component6()Ljava/lang/Boolean;

    move-result-object v0

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneEnableCondition;->ACCOUNT_NOT_SIGNED_IN:Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneEnableCondition;

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneEnableCondition;->OK:Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneEnableCondition;

    if-ne v1, v2, :cond_2

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lf9/u0;->j:I

    goto :goto_1

    :cond_1
    iget v0, p0, Lf9/u0;->k:I

    goto :goto_1

    :cond_2
    iget v0, p0, Lf9/u0;->i:I

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Lcom/samsung/android/rubin/sdk/common/result/ApiResult;->getCode()Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getRubinState: error "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    const/4 v0, 0x0

    :goto_1
    iput v0, p0, Lf9/u0;->A:I

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "RuneStoneManager"

    return-object p0
.end method
