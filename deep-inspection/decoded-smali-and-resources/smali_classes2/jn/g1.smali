.class public abstract Ljn/g1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgn/b;


# static fields
.field public static final a:Ljn/y;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    sget-object v0, Ljn/j;->b:Ljn/j;

    const-string v1, "kotlin.UByte"

    invoke-static {v1, v0}, Lzn/a;->b(Ljava/lang/String;Lgn/b;)Ljn/y;

    move-result-object v0

    sput-object v0, Ljn/g1;->a:Ljn/y;

    return-void
.end method
