.class public abstract Llm/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lzh/a;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    sget-object v0, Lgm/c;->c:Ljava/util/logging/Logger;

    new-instance v0, Lzh/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lzh/a;-><init>(Ljava/lang/Object;)V

    sput-object v0, Llm/a;->a:Lzh/a;

    return-void
.end method
