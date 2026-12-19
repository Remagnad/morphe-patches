.class public abstract Lsc/h;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Landroid/widget/ImageButton;

.field public final h:Landroid/widget/FrameLayout;

.field public i:Ljava/lang/Integer;

.field public j:Ljava/lang/Boolean;

.field public k:Ljava/lang/Float;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/ImageButton;Landroid/widget/FrameLayout;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lsc/h;->e:Landroid/widget/ImageButton;

    iput-object p4, p0, Lsc/h;->h:Landroid/widget/FrameLayout;

    return-void
.end method


# virtual methods
.method public abstract c(Ljava/lang/Boolean;)V
.end method

.method public abstract d(Ljava/lang/Float;)V
.end method

.method public abstract e(Ljava/lang/Integer;)V
.end method
