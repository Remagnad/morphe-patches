.class public Lgm/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final c:Ljava/util/logging/Logger;

.field public static final d:Lgm/c;


# instance fields
.field public final a:Lr6/c;

.field public final b:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-class v0, Lgm/c;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lgm/c;->c:Ljava/util/logging/Logger;

    new-instance v0, Lr6/c;

    const/16 v1, 0xd

    invoke-direct {v0, v1}, Lr6/c;-><init>(I)V

    new-instance v1, Lgm/c;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v0}, Lgm/c;-><init>(Lgm/c;Lr6/c;)V

    sput-object v1, Lgm/c;->d:Lgm/c;

    return-void
.end method

.method public constructor <init>(Lgm/c;Lr6/c;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lgm/c;->a:Lr6/c;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget p1, p1, Lgm/c;->b:I

    add-int/lit8 p1, p1, 0x1

    :goto_0
    iput p1, p0, Lgm/c;->b:I

    const/16 p0, 0x3e8

    if-ne p1, p0, :cond_1

    sget-object p0, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    sget-object p2, Lgm/c;->c:Ljava/util/logging/Logger;

    const-string v0, "Context ancestry chain length is abnormally long. This suggests an error in application code. Length exceeded: 1000"

    invoke-virtual {p2, p0, v0, p1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method
