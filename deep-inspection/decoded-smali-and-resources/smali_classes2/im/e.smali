.class public final Lim/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public final e:Lgm/c;

.field public final h:Lim/i;

.field public final i:Z


# direct methods
.method public constructor <init>(Lim/d;)V
    .locals 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lim/e;->h:Lim/i;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lim/e;->i:Z

    sget-object v1, Lgm/c;->c:Ljava/util/logging/Logger;

    sget-object v1, Lgm/a;->a:Lgm/b;

    move-object v2, v1

    check-cast v2, Lgm/h;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lgm/h;->b:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lgm/c;

    sget-object v4, Lgm/c;->d:Lgm/c;

    if-nez v3, :cond_0

    move-object v3, v4

    :cond_0
    if-nez v3, :cond_1

    move-object v3, v4

    :cond_1
    sget-object v5, Llm/a;->a:Lzh/a;

    const-string v5, "context"

    invoke-static {v3, v5}, Luh/a;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, v3, Lgm/c;->a:Lr6/c;

    iget-object v5, v5, Lr6/c;->h:Ljava/lang/Object;

    check-cast v5, Lgm/g;

    sget-object v6, Llm/a;->a:Lzh/a;

    const/16 v7, 0xd

    if-nez v5, :cond_2

    new-instance v0, Lr6/c;

    new-instance v5, Lgm/f;

    invoke-direct {v5, v6, p1}, Lgm/f;-><init>(Lzh/a;Lim/d;)V

    invoke-direct {v0, v7, v5}, Lr6/c;-><init>(ILjava/lang/Object;)V

    goto :goto_0

    :cond_2
    new-instance v8, Lr6/c;

    invoke-virtual {v6}, Ljava/lang/Object;->hashCode()I

    move-result v9

    invoke-interface {v5, v6, v9, p1, v0}, Lgm/g;->b(Lzh/a;ILim/d;I)Lgm/g;

    move-result-object p1

    invoke-direct {v8, v7, p1}, Lr6/c;-><init>(ILjava/lang/Object;)V

    move-object v0, v8

    :goto_0
    new-instance p1, Lgm/c;

    invoke-direct {p1, v3, v0}, Lgm/c;-><init>(Lgm/c;Lr6/c;)V

    check-cast v1, Lgm/h;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgm/c;

    if-nez v0, :cond_3

    move-object v0, v4

    :cond_3
    invoke-virtual {v2, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    if-nez v0, :cond_4

    goto :goto_1

    :cond_4
    move-object v4, v0

    :goto_1
    iput-object v4, p0, Lim/e;->e:Lgm/c;

    return-void
.end method


# virtual methods
.method public final close()V
    .locals 7

    sget-object v0, Lgm/c;->c:Ljava/util/logging/Logger;

    sget-object v0, Lgm/a;->a:Lgm/b;

    move-object v1, v0

    check-cast v1, Lgm/h;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lgm/h;->b:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lgm/c;

    sget-object v3, Lgm/c;->d:Lgm/c;

    if-nez v2, :cond_0

    move-object v2, v3

    :cond_0
    if-nez v2, :cond_1

    move-object v2, v3

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, p0, Lim/e;->e:Lgm/c;

    if-eqz v4, :cond_7

    check-cast v0, Lgm/h;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgm/c;

    if-nez v0, :cond_2

    move-object v0, v3

    :cond_2
    if-eq v0, v2, :cond_3

    sget-object v0, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    new-instance v2, Ljava/lang/Throwable;

    invoke-direct {v2}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Throwable;->fillInStackTrace()Ljava/lang/Throwable;

    move-result-object v2

    sget-object v5, Lgm/h;->a:Ljava/util/logging/Logger;

    const-string v6, "Context was not attached when detaching"

    invoke-virtual {v5, v0, v6, v2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    if-eq v4, v3, :cond_4

    invoke-virtual {v1, v4}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :goto_0
    iget-boolean v0, p0, Lim/e;->i:Z

    if-eqz v0, :cond_6

    iget-object p0, p0, Lim/e;->h:Lim/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p0, Lim/f;->a:Lim/a;

    if-eqz p0, :cond_5

    goto :goto_1

    :cond_5
    new-instance p0, Ljava/lang/NullPointerException;

    const-string v0, "options"

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    :goto_1
    return-void

    :cond_7
    new-instance p0, Ljava/lang/NullPointerException;

    const-string v0, "toAttach"

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
