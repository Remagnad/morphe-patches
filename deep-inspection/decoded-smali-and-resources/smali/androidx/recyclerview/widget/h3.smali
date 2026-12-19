.class public final Landroidx/recyclerview/widget/h3;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final d:Le0/f;


# instance fields
.field public a:I

.field public b:Landroidx/recyclerview/widget/s1;

.field public c:Landroidx/recyclerview/widget/s1;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Le0/f;

    const/16 v1, 0x14

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Le0/f;-><init>(II)V

    sput-object v0, Landroidx/recyclerview/widget/h3;->d:Le0/f;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Landroidx/recyclerview/widget/h3;
    .locals 1

    sget-object v0, Landroidx/recyclerview/widget/h3;->d:Le0/f;

    invoke-virtual {v0}, Le0/f;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/h3;

    if-nez v0, :cond_0

    new-instance v0, Landroidx/recyclerview/widget/h3;

    invoke-direct {v0}, Landroidx/recyclerview/widget/h3;-><init>()V

    :cond_0
    return-object v0
.end method
