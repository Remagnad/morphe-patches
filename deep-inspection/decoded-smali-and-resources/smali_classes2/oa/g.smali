.class public abstract Loa/g;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic m:I


# instance fields
.field public final e:Landroid/widget/LinearLayout;

.field public final h:Landroid/widget/LinearLayout;

.field public final i:Landroid/widget/Button;

.field public final j:Landroid/widget/Button;

.field public final k:Landroid/widget/LinearLayout;

.field public l:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/LinearLayout;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Loa/g;->e:Landroid/widget/LinearLayout;

    iput-object p4, p0, Loa/g;->h:Landroid/widget/LinearLayout;

    iput-object p5, p0, Loa/g;->i:Landroid/widget/Button;

    iput-object p6, p0, Loa/g;->j:Landroid/widget/Button;

    iput-object p7, p0, Loa/g;->k:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;)V
.end method
