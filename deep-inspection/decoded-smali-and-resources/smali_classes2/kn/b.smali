.class public abstract Lkn/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final b:Lkn/a;


# instance fields
.field public final a:Lln/c;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lkn/a;

    invoke-direct {v0}, Lkn/a;-><init>()V

    sput-object v0, Lkn/b;->b:Lkn/a;

    return-void
.end method

.method public constructor <init>(Lln/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkn/b;->a:Lln/c;

    return-void
.end method
