.class public final synthetic La4/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:La4/j;


# direct methods
.method public synthetic constructor <init>(La4/j;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La4/l;->a:La4/j;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 1

    new-instance v0, La4/b0;

    iget-object p0, p0, La4/l;->a:La4/j;

    invoke-direct {v0, p0}, La4/b0;-><init>(La4/j;)V

    return-object v0
.end method
