.class public final Ld0/g;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final c:Ld0/g;


# instance fields
.field public volatile a:Ljava/lang/Thread;

.field public volatile b:Ld0/g;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Ld0/g;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ld0/g;-><init>(I)V

    sput-object v0, Ld0/g;->c:Ld0/g;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    sget-object v0, Ld0/h;->l:Lg/b;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lg/b;->p(Ld0/g;Ljava/lang/Thread;)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
