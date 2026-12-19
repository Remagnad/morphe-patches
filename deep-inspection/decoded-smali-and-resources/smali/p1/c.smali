.class public final Lp1/c;
.super Landroidx/lifecycle/ViewModel;
.source "SourceFile"


# static fields
.field public static final h:Lp1/b;


# instance fields
.field public final e:Landroidx/collection/l;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lp1/b;

    invoke-direct {v0}, Lp1/b;-><init>()V

    sput-object v0, Lp1/c;->h:Lp1/b;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    new-instance v0, Landroidx/collection/l;

    invoke-direct {v0}, Landroidx/collection/l;-><init>()V

    iput-object v0, p0, Lp1/c;->e:Landroidx/collection/l;

    return-void
.end method


# virtual methods
.method public final onCleared()V
    .locals 5

    invoke-super {p0}, Landroidx/lifecycle/ViewModel;->onCleared()V

    iget-object p0, p0, Lp1/c;->e:Landroidx/collection/l;

    iget v0, p0, Landroidx/collection/l;->i:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-gtz v0, :cond_1

    iget-object v3, p0, Landroidx/collection/l;->h:[Ljava/lang/Object;

    move v4, v2

    :goto_0
    if-ge v4, v0, :cond_0

    aput-object v1, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    iput v2, p0, Landroidx/collection/l;->i:I

    return-void

    :cond_1
    iget-object p0, p0, Landroidx/collection/l;->h:[Ljava/lang/Object;

    aget-object p0, p0, v2

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v1
.end method
