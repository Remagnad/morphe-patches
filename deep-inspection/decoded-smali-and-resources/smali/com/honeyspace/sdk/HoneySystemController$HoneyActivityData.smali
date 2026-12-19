.class public final Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/HoneySystemController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "HoneyActivityData"
.end annotation


# instance fields
.field private final activity:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private intentCallback:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private final intentLauncher:Landroidx/activity/result/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/d;"
        }
    .end annotation
.end field

.field private isEnterCompleted:Z

.field private permissionCallback:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private final permissionLauncher:Landroidx/activity/result/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/d;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Landroidx/activity/result/d;Lum/c;Landroidx/activity/result/d;Lum/c;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;",
            "Landroidx/activity/result/d;",
            "Lum/c;",
            "Landroidx/activity/result/d;",
            "Lum/c;",
            "Z)V"
        }
    .end annotation

    const-string v0, "activity"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "intentLauncher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "permissionLauncher"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->activity:Ljava/lang/ref/WeakReference;

    .line 3
    iput-object p2, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->intentLauncher:Landroidx/activity/result/d;

    .line 4
    iput-object p3, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->intentCallback:Lum/c;

    .line 5
    iput-object p4, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->permissionLauncher:Landroidx/activity/result/d;

    .line 6
    iput-object p5, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->permissionCallback:Lum/c;

    .line 7
    iput-boolean p6, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->isEnterCompleted:Z

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/ref/WeakReference;Landroidx/activity/result/d;Lum/c;Landroidx/activity/result/d;Lum/c;ZILkotlin/jvm/internal/f;)V
    .locals 9

    and-int/lit8 v0, p7, 0x4

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v5, v1

    goto :goto_0

    :cond_0
    move-object v5, p3

    :goto_0
    and-int/lit8 v0, p7, 0x10

    if-eqz v0, :cond_1

    move-object v7, v1

    goto :goto_1

    :cond_1
    move-object v7, p5

    :goto_1
    and-int/lit8 v0, p7, 0x20

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    move v8, v0

    goto :goto_2

    :cond_2
    move v8, p6

    :goto_2
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v6, p4

    .line 8
    invoke-direct/range {v2 .. v8}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;-><init>(Ljava/lang/ref/WeakReference;Landroidx/activity/result/d;Lum/c;Landroidx/activity/result/d;Lum/c;Z)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;Ljava/lang/ref/WeakReference;Landroidx/activity/result/d;Lum/c;Landroidx/activity/result/d;Lum/c;ZILjava/lang/Object;)Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->activity:Ljava/lang/ref/WeakReference;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->intentLauncher:Landroidx/activity/result/d;

    :cond_1
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->intentCallback:Lum/c;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->permissionLauncher:Landroidx/activity/result/d;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->permissionCallback:Lum/c;

    :cond_4
    move-object v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget-boolean p6, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->isEnterCompleted:Z

    :cond_5
    move v3, p6

    move-object p2, p0

    move-object p3, p1

    move-object p4, p8

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    move p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->copy(Ljava/lang/ref/WeakReference;Landroidx/activity/result/d;Lum/c;Landroidx/activity/result/d;Lum/c;Z)Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/ref/WeakReference;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->activity:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method public final component2()Landroidx/activity/result/d;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/activity/result/d;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->intentLauncher:Landroidx/activity/result/d;

    return-object p0
.end method

.method public final component3()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->intentCallback:Lum/c;

    return-object p0
.end method

.method public final component4()Landroidx/activity/result/d;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/activity/result/d;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->permissionLauncher:Landroidx/activity/result/d;

    return-object p0
.end method

.method public final component5()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->permissionCallback:Lum/c;

    return-object p0
.end method

.method public final component6()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->isEnterCompleted:Z

    return p0
.end method

.method public final copy(Ljava/lang/ref/WeakReference;Landroidx/activity/result/d;Lum/c;Landroidx/activity/result/d;Lum/c;Z)Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;",
            "Landroidx/activity/result/d;",
            "Lum/c;",
            "Landroidx/activity/result/d;",
            "Lum/c;",
            "Z)",
            "Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;"
        }
    .end annotation

    const-string p0, "activity"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "intentLauncher"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "permissionLauncher"

    invoke-static {p4, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;-><init>(Ljava/lang/ref/WeakReference;Landroidx/activity/result/d;Lum/c;Landroidx/activity/result/d;Lum/c;Z)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    iget-object v1, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->activity:Ljava/lang/ref/WeakReference;

    iget-object v3, p1, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->activity:Ljava/lang/ref/WeakReference;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->intentLauncher:Landroidx/activity/result/d;

    iget-object v3, p1, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->intentLauncher:Landroidx/activity/result/d;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->intentCallback:Lum/c;

    iget-object v3, p1, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->intentCallback:Lum/c;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->permissionLauncher:Landroidx/activity/result/d;

    iget-object v3, p1, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->permissionLauncher:Landroidx/activity/result/d;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->permissionCallback:Lum/c;

    iget-object v3, p1, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->permissionCallback:Lum/c;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-boolean p0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->isEnterCompleted:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->isEnterCompleted:Z

    if-eq p0, p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getActivity()Ljava/lang/ref/WeakReference;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->activity:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method public final getIntentCallback()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->intentCallback:Lum/c;

    return-object p0
.end method

.method public final getIntentLauncher()Landroidx/activity/result/d;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/activity/result/d;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->intentLauncher:Landroidx/activity/result/d;

    return-object p0
.end method

.method public final getPermissionCallback()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->permissionCallback:Lum/c;

    return-object p0
.end method

.method public final getPermissionLauncher()Landroidx/activity/result/d;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/activity/result/d;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->permissionLauncher:Landroidx/activity/result/d;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->intentLauncher:Landroidx/activity/result/d;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->intentCallback:Lum/c;

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->permissionLauncher:Landroidx/activity/result/d;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->permissionCallback:Lum/c;

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->isEnterCompleted:Z

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    :cond_2
    add-int/2addr v0, p0

    return v0
.end method

.method public final isEnterCompleted()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->isEnterCompleted:Z

    return p0
.end method

.method public final setEnterCompleted(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->isEnterCompleted:Z

    return-void
.end method

.method public final setIntentCallback(Lum/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->intentCallback:Lum/c;

    return-void
.end method

.method public final setPermissionCallback(Lum/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->permissionCallback:Lum/c;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->activity:Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->intentLauncher:Landroidx/activity/result/d;

    iget-object v2, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->intentCallback:Lum/c;

    iget-object v3, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->permissionLauncher:Landroidx/activity/result/d;

    iget-object v4, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->permissionCallback:Lum/c;

    iget-boolean p0, p0, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->isEnterCompleted:Z

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "HoneyActivityData(activity="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", intentLauncher="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", intentCallback="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", permissionLauncher="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", permissionCallback="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", isEnterCompleted="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
