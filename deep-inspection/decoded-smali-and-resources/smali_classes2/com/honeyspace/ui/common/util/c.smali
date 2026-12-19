.class public final synthetic Lcom/honeyspace/ui/common/util/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/InputFilter;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/content/Context;

.field public final synthetic c:Landroid/view/View;

.field public final synthetic d:Z


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/view/View;IZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p3, p0, Lcom/honeyspace/ui/common/util/c;->a:I

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/c;->b:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/util/c;->c:Landroid/view/View;

    iput-boolean p4, p0, Lcom/honeyspace/ui/common/util/c;->d:Z

    return-void
.end method


# virtual methods
.method public final filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
    .locals 10

    move-object v0, p0

    iget v1, v0, Lcom/honeyspace/ui/common/util/c;->a:I

    iget-object v2, v0, Lcom/honeyspace/ui/common/util/c;->b:Landroid/content/Context;

    iget-object v3, v0, Lcom/honeyspace/ui/common/util/c;->c:Landroid/view/View;

    iget-boolean v4, v0, Lcom/honeyspace/ui/common/util/c;->d:Z

    move v0, v1

    move-object v1, v2

    move-object v2, v3

    move v3, v4

    move-object v4, p1

    move v5, p2

    move v6, p3

    move-object v7, p4

    move v8, p5

    move/from16 v9, p6

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/ui/common/util/EditTitleFilter;->a(ILandroid/content/Context;Landroid/view/View;ZLjava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method
