.class public final Ltj/g;
.super Landroidx/recyclerview/widget/t2;
.source "SourceFile"


# instance fields
.field public final e:Landroid/view/View;

.field public final h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/view/widget/MaskingPreview;

.field public final i:Landroid/view/View;

.field public final j:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/t2;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a01db

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Ltj/g;->e:Landroid/view/View;

    const v0, 0x7f0a03c8

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/view/widget/MaskingPreview;

    iput-object v0, p0, Ltj/g;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/view/widget/MaskingPreview;

    const v0, 0x7f0a03bd

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ltj/g;->j:Landroid/widget/TextView;

    const v0, 0x7f0a062c

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Ltj/g;->i:Landroid/view/View;

    return-void
.end method
