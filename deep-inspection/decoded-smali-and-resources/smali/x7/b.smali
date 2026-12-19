.class public final Lx7/b;
.super Ljava/lang/RuntimeException;
.source "SourceFile"


# instance fields
.field public final e:Ljava/lang/StringBuffer;


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "immutable instance"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance v0, Ljava/lang/StringBuffer;

    const/16 v1, 0xc8

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    iput-object v0, p0, Lx7/b;->e:Ljava/lang/StringBuffer;

    return-void
.end method


# virtual methods
.method public final a(Ljava/io/PrintStream;)V
    .locals 0

    invoke-super {p0, p1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintStream;)V

    iget-object p0, p0, Lx7/b;->e:Ljava/lang/StringBuffer;

    invoke-virtual {p1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    return-void
.end method

.method public final b(Ljava/io/PrintWriter;)V
    .locals 0

    invoke-super {p0, p1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    iget-object p0, p0, Lx7/b;->e:Ljava/lang/StringBuffer;

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    return-void
.end method

.method public final bridge synthetic printStackTrace(Ljava/io/PrintStream;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lx7/b;->a(Ljava/io/PrintStream;)V

    return-void
.end method

.method public final bridge synthetic printStackTrace(Ljava/io/PrintWriter;)V
    .locals 0

    .line 2
    invoke-virtual {p0, p1}, Lx7/b;->b(Ljava/io/PrintWriter;)V

    return-void
.end method
