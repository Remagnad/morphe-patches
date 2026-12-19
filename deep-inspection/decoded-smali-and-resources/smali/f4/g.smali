.class public final Lf4/g;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final b:Lf4/g;


# instance fields
.field public final a:Landroidx/collection/e;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lf4/g;

    invoke-direct {v0}, Lf4/g;-><init>()V

    sput-object v0, Lf4/g;->b:Lf4/g;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroidx/collection/e;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Landroidx/collection/e;-><init>(I)V

    iput-object v0, p0, Lf4/g;->a:Landroidx/collection/e;

    return-void
.end method
