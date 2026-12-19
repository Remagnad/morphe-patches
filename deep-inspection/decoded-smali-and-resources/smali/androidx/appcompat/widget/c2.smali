.class public final Landroidx/appcompat/widget/c2;
.super Landroidx/appcompat/widget/y1;
.source "SourceFile"

# interfaces
.implements Landroidx/appcompat/widget/z1;


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2, p3}, Landroidx/appcompat/widget/y1;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method


# virtual methods
.method public final l(Lk/l;Lk/n;)V
    .locals 0

    return-void
.end method

.method public final m(Lk/l;Landroid/view/MenuItem;)V
    .locals 0

    return-void
.end method

.method public final o(Landroid/content/Context;Z)Landroidx/appcompat/widget/l1;
    .locals 1

    new-instance v0, Landroidx/appcompat/widget/b2;

    invoke-direct {v0, p1, p2}, Landroidx/appcompat/widget/b2;-><init>(Landroid/content/Context;Z)V

    invoke-virtual {v0, p0}, Landroidx/appcompat/widget/b2;->setHoverListener(Landroidx/appcompat/widget/z1;)V

    return-object v0
.end method
