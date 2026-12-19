.class public abstract Lhk/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final TAG:Ljava/lang/String; = "Edge.CocktailBarSettingsObserver"


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field private mType:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private mValue:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/os/Handler;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhk/c;->mHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public dispatchChange(Ljava/lang/Object;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    iget-object v1, p0, Lhk/c;->mType:Ljava/lang/Class;

    const-string v2, "Edge.CocktailBarSettingsObserver"

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lhk/c;->mValue:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "dispatchChange : same value"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iput-object p1, p0, Lhk/c;->mValue:Ljava/lang/Object;

    iget-object p1, p0, Lhk/c;->mHandler:Landroid/os/Handler;

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lhk/c;->onChange()V

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/honeyspace/ui/common/widget/a;

    const/16 v1, 0x1c

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void

    :cond_2
    const-string p0, "dispatchChange : wrong class type"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public abstract onChange()V
.end method

.method public setSettingValue(Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lhk/c;->mType:Ljava/lang/Class;

    iput-object p2, p0, Lhk/c;->mValue:Ljava/lang/Object;

    return-void
.end method
