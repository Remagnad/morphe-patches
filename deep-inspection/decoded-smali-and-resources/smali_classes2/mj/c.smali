.class public abstract Lmj/c;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Landroid/widget/FrameLayout;

.field public final h:Landroidx/appcompat/widget/SearchView;

.field public final i:Landroid/widget/TextView;

.field public final j:Landroidx/appcompat/widget/AppCompatSpinner;

.field public final k:Landroid/widget/LinearLayout;

.field public final l:Landroid/widget/RelativeLayout;

.field public m:Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/FrameLayout;Landroidx/appcompat/widget/SearchView;Landroid/widget/TextView;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/widget/LinearLayout;Landroid/widget/RelativeLayout;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lmj/c;->e:Landroid/widget/FrameLayout;

    iput-object p4, p0, Lmj/c;->h:Landroidx/appcompat/widget/SearchView;

    iput-object p5, p0, Lmj/c;->i:Landroid/widget/TextView;

    iput-object p6, p0, Lmj/c;->j:Landroidx/appcompat/widget/AppCompatSpinner;

    iput-object p7, p0, Lmj/c;->k:Landroid/widget/LinearLayout;

    iput-object p8, p0, Lmj/c;->l:Landroid/widget/RelativeLayout;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;)V
.end method
