.class public final Lcom/honeyspace/transition/data/AppTransitionParams;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;
    }
.end annotation


# instance fields
.field private final params:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    const-string v0, "animationType"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x6636b047

    if-eq v0, v1, :cond_4

    const v1, 0x1c8b1a03

    if-eq v0, v1, :cond_2

    const v1, 0x58dcc5a9

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "LowestEnd"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, Lcom/honeyspace/transition/data/LowestEndTransitionParams;

    invoke-direct {p1}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;-><init>()V

    goto :goto_1

    :cond_2
    const-string v0, "LowEndFast"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    new-instance p1, Lcom/honeyspace/transition/data/LowEndFastTransitionParams;

    invoke-direct {p1}, Lcom/honeyspace/transition/data/LowEndFastTransitionParams;-><init>()V

    goto :goto_1

    :cond_4
    const-string v0, "HighEnd"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    :goto_0
    new-instance p1, Lcom/honeyspace/transition/data/LowEndTransitionParams;

    invoke-direct {p1}, Lcom/honeyspace/transition/data/LowEndTransitionParams;-><init>()V

    goto :goto_1

    :cond_5
    new-instance p1, Lcom/honeyspace/transition/data/HighEndTransitionParams;

    invoke-direct {p1}, Lcom/honeyspace/transition/data/HighEndTransitionParams;-><init>()V

    :goto_1
    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams;->params:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    return-void
.end method


# virtual methods
.method public final getParams()Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams;->params:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    return-object p0
.end method
