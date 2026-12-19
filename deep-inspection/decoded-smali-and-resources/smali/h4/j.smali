.class public final Lh4/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lh4/b;


# instance fields
.field public final a:Lg4/e;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lg4/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lh4/j;->a:Lg4/e;

    return-void
.end method


# virtual methods
.method public final a(La4/x;Li4/b;)Lc4/d;
    .locals 1

    new-instance v0, Lc4/r;

    invoke-direct {v0, p1, p2, p0}, Lc4/r;-><init>(La4/x;Li4/b;Lh4/j;)V

    return-object v0
.end method
