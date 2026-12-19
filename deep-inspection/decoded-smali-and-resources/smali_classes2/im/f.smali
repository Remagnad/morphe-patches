.class public abstract Lim/f;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lim/a;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lzh/a;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Lzh/a;-><init>(I)V

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, v0, Lzh/a;->h:Ljava/lang/Object;

    invoke-virtual {v0}, Lzh/a;->d()Lim/a;

    move-result-object v0

    sput-object v0, Lim/f;->a:Lim/a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
