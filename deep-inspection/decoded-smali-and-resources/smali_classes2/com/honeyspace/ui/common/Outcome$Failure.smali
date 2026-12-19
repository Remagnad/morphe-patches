.class public final Lcom/honeyspace/ui/common/Outcome$Failure;
.super Lcom/honeyspace/ui/common/Outcome;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/Outcome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Failure"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/honeyspace/ui/common/Outcome<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final e:Ljava/lang/Throwable;


# direct methods
.method public constructor <init>(Ljava/lang/Throwable;)V
    .locals 1

    const-string v0, "e"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/Outcome;-><init>(Lkotlin/jvm/internal/f;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/Outcome$Failure;->e:Ljava/lang/Throwable;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/Outcome$Failure;Ljava/lang/Throwable;ILjava/lang/Object;)Lcom/honeyspace/ui/common/Outcome$Failure;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/Outcome$Failure;->e:Ljava/lang/Throwable;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/Outcome$Failure;->copy(Ljava/lang/Throwable;)Lcom/honeyspace/ui/common/Outcome$Failure;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Throwable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/Outcome$Failure;->e:Ljava/lang/Throwable;

    return-object p0
.end method

.method public final copy(Ljava/lang/Throwable;)Lcom/honeyspace/ui/common/Outcome$Failure;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            ")",
            "Lcom/honeyspace/ui/common/Outcome$Failure<",
            "TT;>;"
        }
    .end annotation

    const-string p0, "e"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/ui/common/Outcome$Failure;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/Outcome$Failure;-><init>(Ljava/lang/Throwable;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/Outcome$Failure;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/Outcome$Failure;

    iget-object p0, p0, Lcom/honeyspace/ui/common/Outcome$Failure;->e:Ljava/lang/Throwable;

    iget-object p1, p1, Lcom/honeyspace/ui/common/Outcome$Failure;->e:Ljava/lang/Throwable;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final getE()Ljava/lang/Throwable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/Outcome$Failure;->e:Ljava/lang/Throwable;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/Outcome$Failure;->e:Ljava/lang/Throwable;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/common/Outcome$Failure;->e:Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failure(e="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
