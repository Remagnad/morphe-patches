.class public final Lqn/c;
.super Ljava/lang/RuntimeException;
.source "SourceFile"


# instance fields
.field public final e:Ljava/io/IOException;

.field public h:Ljava/io/IOException;


# direct methods
.method public constructor <init>(Ljava/io/IOException;)V
    .locals 0

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    iput-object p1, p0, Lqn/c;->e:Ljava/io/IOException;

    iput-object p1, p0, Lqn/c;->h:Ljava/io/IOException;

    return-void
.end method
