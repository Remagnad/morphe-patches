.class public final Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/performance/DeJankUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DeJankRunnable"
.end annotation


# instance fields
.field private final detail:Ljava/lang/String;

.field private final needImmediate:Z

.field private runnable:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Ljava/lang/Runnable;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;->runnable:Ljava/lang/Runnable;

    iput-boolean p2, p0, Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;->needImmediate:Z

    iput-object p3, p0, Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;->detail:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getDetail()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;->detail:Ljava/lang/String;

    return-object p0
.end method

.method public final getNeedImmediate()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;->needImmediate:Z

    return p0
.end method

.method public final getRunnable()Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;->runnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method public final setRunnable(Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;->runnable:Ljava/lang/Runnable;

    return-void
.end method
