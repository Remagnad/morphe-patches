.class public final Lf/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic e:Landroidx/appcompat/app/AlertController$RecycleListView;

.field public final synthetic h:Lf/n;

.field public final synthetic i:Lf/k;


# direct methods
.method public constructor <init>(Lf/k;Landroidx/appcompat/app/AlertController$RecycleListView;Lf/n;)V
    .locals 0

    iput-object p1, p0, Lf/j;->i:Lf/k;

    iput-object p2, p0, Lf/j;->e:Landroidx/appcompat/app/AlertController$RecycleListView;

    iput-object p3, p0, Lf/j;->h:Lf/n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    iget-object p1, p0, Lf/j;->i:Lf/k;

    iget-object p2, p1, Lf/k;->p:[Z

    iget-object p4, p0, Lf/j;->e:Landroidx/appcompat/app/AlertController$RecycleListView;

    if-eqz p2, :cond_0

    invoke-virtual {p4, p3}, Landroid/widget/AbsListView;->isItemChecked(I)Z

    move-result p5

    aput-boolean p5, p2, p3

    :cond_0
    iget-object p1, p1, Lf/k;->t:Landroid/content/DialogInterface$OnMultiChoiceClickListener;

    iget-object p0, p0, Lf/j;->h:Lf/n;

    iget-object p0, p0, Lf/n;->b:Lf/n0;

    invoke-virtual {p4, p3}, Landroid/widget/AbsListView;->isItemChecked(I)Z

    move-result p2

    invoke-interface {p1, p0, p3, p2}, Landroid/content/DialogInterface$OnMultiChoiceClickListener;->onClick(Landroid/content/DialogInterface;IZ)V

    return-void
.end method
