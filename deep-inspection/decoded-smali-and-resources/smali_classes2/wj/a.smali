.class public final synthetic Lwj/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwj/a;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    iget-object p0, p0, Lwj/a;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lwj/c;

    iget p2, p1, Lwj/c;->a:I

    const/16 p3, 0xa

    if-ne p2, p3, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->i0:Ljava/lang/Integer;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->Z()V

    goto :goto_0

    :cond_0
    iget p4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->e0:I

    if-eq p4, p2, :cond_1

    iput p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->e0:I

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->d0:Lwj/b;

    invoke-virtual {p2}, Lwj/b;->notifyDataSetChanged()V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, " onclick select index : "

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->e0:I

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p4, "Edge.ColorSelectorPreference"

    invoke-static {p4, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget p1, p1, Lwj/c;->a:I

    if-eq p1, p3, :cond_1

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->j0:Lzj/b;

    iget p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->e0:I

    check-cast p1, Lqj/e;

    iget-object p3, p0, Landroidx/preference/Preference;->e:Landroid/content/Context;

    invoke-virtual {p1, p3, p2}, Lqj/e;->a(Landroid/content/Context;I)I

    move-result p1

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->j0:Lzj/b;

    iget p4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->e0:I

    check-cast p2, Lqj/e;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p3, p4, p1}, Luh/a;->Z(Landroid/content/Context;II)V

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->h0:I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->j0:Lzj/b;

    const/4 p2, 0x1

    check-cast p0, Lqj/e;

    invoke-virtual {p0, p1, p2}, Lqj/e;->c(IZ)V

    :cond_1
    :goto_0
    return-void
.end method
