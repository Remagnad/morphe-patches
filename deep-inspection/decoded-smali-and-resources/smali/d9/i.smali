.class public abstract Ld9/i;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Landroid/widget/RelativeLayout;

.field public final h:Landroid/widget/TextView;

.field public i:Lt9/a;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/RelativeLayout;Landroid/widget/TextView;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Ld9/i;->e:Landroid/widget/RelativeLayout;

    iput-object p4, p0, Ld9/i;->h:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public abstract c(Lt9/a;)V
.end method
