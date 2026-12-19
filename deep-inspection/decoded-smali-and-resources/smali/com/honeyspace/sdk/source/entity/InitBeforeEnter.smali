.class public final Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;
.super Lcom/honeyspace/sdk/source/entity/GestureEvent;
.source "SourceFile"


# instance fields
.field private final fromSettings:Z

.field private final homeIsOnTop:Z

.field private final isEnterFromHomeQuickSwitch:Z

.field private final isToggle:Z

.field private final requestFocus:Z

.field private final taskList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(ZLjava/util/List;ZZZZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/Object;",
            ">;ZZZZ)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lcom/honeyspace/sdk/source/entity/GestureEvent;-><init>(Lkotlin/jvm/internal/f;)V

    .line 3
    iput-boolean p1, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->requestFocus:Z

    .line 4
    iput-object p2, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->taskList:Ljava/util/List;

    .line 5
    iput-boolean p3, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->homeIsOnTop:Z

    .line 6
    iput-boolean p4, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isEnterFromHomeQuickSwitch:Z

    .line 7
    iput-boolean p5, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isToggle:Z

    .line 8
    iput-boolean p6, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->fromSettings:Z

    return-void
.end method

.method public synthetic constructor <init>(ZLjava/util/List;ZZZZILkotlin/jvm/internal/f;)V
    .locals 7

    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_0

    const/4 p2, 0x0

    :cond_0
    move-object v2, p2

    and-int/lit8 p2, p7, 0x4

    const/4 p8, 0x0

    if-eqz p2, :cond_1

    move v3, p8

    goto :goto_0

    :cond_1
    move v3, p3

    :goto_0
    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_2

    move v4, p8

    goto :goto_1

    :cond_2
    move v4, p4

    :goto_1
    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_3

    move v5, p8

    goto :goto_2

    :cond_3
    move v5, p5

    :goto_2
    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_4

    move v6, p8

    goto :goto_3

    :cond_4
    move v6, p6

    :goto_3
    move-object v0, p0

    move v1, p1

    .line 1
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;-><init>(ZLjava/util/List;ZZZZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;ZLjava/util/List;ZZZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-boolean p1, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->requestFocus:Z

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->taskList:Ljava/util/List;

    :cond_1
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-boolean p3, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->homeIsOnTop:Z

    :cond_2
    move v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-boolean p4, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isEnterFromHomeQuickSwitch:Z

    :cond_3
    move v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget-boolean p5, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isToggle:Z

    :cond_4
    move v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget-boolean p6, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->fromSettings:Z

    :cond_5
    move v3, p6

    move-object p2, p0

    move p3, p1

    move-object p4, p8

    move p5, v0

    move p6, v1

    move p7, v2

    move p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->copy(ZLjava/util/List;ZZZZ)Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->requestFocus:Z

    return p0
.end method

.method public final component2()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->taskList:Ljava/util/List;

    return-object p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->homeIsOnTop:Z

    return p0
.end method

.method public final component4()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isEnterFromHomeQuickSwitch:Z

    return p0
.end method

.method public final component5()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isToggle:Z

    return p0
.end method

.method public final component6()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->fromSettings:Z

    return p0
.end method

.method public final copy(ZLjava/util/List;ZZZZ)Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/Object;",
            ">;ZZZZ)",
            "Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;"
        }
    .end annotation

    new-instance p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;-><init>(ZLjava/util/List;ZZZZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->requestFocus:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->requestFocus:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->taskList:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->taskList:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->homeIsOnTop:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->homeIsOnTop:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isEnterFromHomeQuickSwitch:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isEnterFromHomeQuickSwitch:Z

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isToggle:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isToggle:Z

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->fromSettings:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->fromSettings:Z

    if-eq p0, p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getFromSettings()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->fromSettings:Z

    return p0
.end method

.method public final getHomeIsOnTop()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->homeIsOnTop:Z

    return p0
.end method

.method public final getRequestFocus()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->requestFocus:Z

    return p0
.end method

.method public final getTaskList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->taskList:Ljava/util/List;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->requestFocus:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    move v0, v1

    :cond_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->taskList:Ljava/util/List;

    if-nez v2, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v2, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->homeIsOnTop:Z

    if-eqz v2, :cond_2

    move v2, v1

    :cond_2
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v2, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isEnterFromHomeQuickSwitch:Z

    if-eqz v2, :cond_3

    move v2, v1

    :cond_3
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v2, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isToggle:Z

    if-eqz v2, :cond_4

    move v2, v1

    :cond_4
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->fromSettings:Z

    if-eqz p0, :cond_5

    goto :goto_1

    :cond_5
    move v1, p0

    :goto_1
    add-int/2addr v0, v1

    return v0
.end method

.method public final isEnterFromHomeQuickSwitch()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isEnterFromHomeQuickSwitch:Z

    return p0
.end method

.method public final isToggle()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isToggle:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->requestFocus:Z

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->taskList:Ljava/util/List;

    iget-boolean v2, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->homeIsOnTop:Z

    iget-boolean v3, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isEnterFromHomeQuickSwitch:Z

    iget-boolean v4, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isToggle:Z

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->fromSettings:Z

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "InitBeforeEnter(requestFocus="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", taskList="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", homeIsOnTop="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", isEnterFromHomeQuickSwitch="

    const-string v1, ", isToggle="

    invoke-static {v5, v2, v0, v3, v1}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", fromSettings="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
