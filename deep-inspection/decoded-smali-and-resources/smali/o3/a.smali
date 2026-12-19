.class public abstract Lo3/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:[I

.field public static final b:[I


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, 0x7f040586

    aput v2, v0, v1

    sput-object v0, Lo3/a;->a:[I

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lo3/a;->b:[I

    return-void

    :array_0
    .array-data 4
        0x7f040584
        0x7f040585
    .end array-data
.end method
