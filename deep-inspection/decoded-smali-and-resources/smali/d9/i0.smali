.class public abstract Ld9/i0;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Landroid/widget/ImageView;

.field public final h:Landroid/widget/EditText;

.field public final i:Landroid/widget/FrameLayout;

.field public final j:Landroid/widget/ImageView;

.field public final k:Landroid/widget/ImageView;

.field public l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/EditText;Landroid/widget/FrameLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
    .locals 1

    const/4 v0, 0x4

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Ld9/i0;->e:Landroid/widget/ImageView;

    iput-object p4, p0, Ld9/i0;->h:Landroid/widget/EditText;

    iput-object p5, p0, Ld9/i0;->i:Landroid/widget/FrameLayout;

    iput-object p6, p0, Ld9/i0;->j:Landroid/widget/ImageView;

    iput-object p7, p0, Ld9/i0;->k:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;)V
.end method
