.class public abstract Lec/c;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic j:I


# instance fields
.field public final e:Landroid/widget/FrameLayout;

.field public final h:Landroid/widget/TextView;

.field public i:Lcom/honeyspace/sdk/source/entity/IconItem;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/TextView;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lec/c;->e:Landroid/widget/FrameLayout;

    iput-object p4, p0, Lec/c;->h:Landroid/widget/TextView;

    return-void
.end method
