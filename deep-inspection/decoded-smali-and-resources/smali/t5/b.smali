.class public final Lt5/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lt5/b;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lt5/d;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Lt5/b;

    invoke-direct {v0}, Lt5/b;-><init>()V

    sput-object v0, Lt5/b;->a:Lt5/b;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
