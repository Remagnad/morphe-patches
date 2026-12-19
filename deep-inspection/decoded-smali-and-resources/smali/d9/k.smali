.class public abstract Ld9/k;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Landroid/widget/TextView;

.field public final h:Landroid/widget/ImageView;

.field public final i:Landroid/widget/TextView;

.field public final j:Landroid/widget/LinearLayout;

.field public k:Lt9/a;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Ld9/k;->e:Landroid/widget/TextView;

    iput-object p4, p0, Ld9/k;->h:Landroid/widget/ImageView;

    iput-object p5, p0, Ld9/k;->i:Landroid/widget/TextView;

    iput-object p6, p0, Ld9/k;->j:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public abstract c(Lt9/a;)V
.end method
