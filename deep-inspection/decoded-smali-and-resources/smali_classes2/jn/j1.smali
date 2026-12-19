.class public abstract Ljn/j1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgn/b;


# static fields
.field public static final a:Ljn/y;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    sget-object v0, Ljn/c1;->b:Ljn/c1;

    const-string v1, "kotlin.UShort"

    invoke-static {v1, v0}, Lzn/a;->b(Ljava/lang/String;Lgn/b;)Ljn/y;

    move-result-object v0

    sput-object v0, Ljn/j1;->a:Ljn/y;

    return-void
.end method
