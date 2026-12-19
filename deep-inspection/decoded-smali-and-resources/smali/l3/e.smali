.class public final Ll3/e;
.super Ljava/lang/RuntimeException;
.source "SourceFile"


# instance fields
.field public final e:I

.field public final h:Ljava/lang/Throwable;


# direct methods
.method public constructor <init>(ILjava/lang/Throwable;)V
    .locals 1

    const-string v0, "callbackName"

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/parser/a;->u(ILjava/lang/String;)V

    invoke-direct {p0, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    iput p1, p0, Ll3/e;->e:I

    iput-object p2, p0, Ll3/e;->h:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final getCause()Ljava/lang/Throwable;
    .locals 0

    iget-object p0, p0, Ll3/e;->h:Ljava/lang/Throwable;

    return-object p0
.end method
