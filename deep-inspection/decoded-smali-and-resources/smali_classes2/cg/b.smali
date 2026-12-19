.class public final Lcg/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcg/a;


# static fields
.field public static volatile c:Lcg/b;


# instance fields
.field public final a:Lzf/a;

.field public final b:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>(Lzf/b;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcg/b;->a:Lzf/a;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    const-string v0, "newSingleThreadExecutor()"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcg/b;->b:Ljava/util/concurrent/ExecutorService;

    return-void
.end method
