.class public final Lma/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/util/Comparator;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Comparator;Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;I)V
    .locals 0

    iput p3, p0, Lma/y;->e:I

    iput-object p1, p0, Lma/y;->h:Ljava/util/Comparator;

    iput-object p2, p0, Lma/y;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2

    iget v0, p0, Lma/y;->e:I

    iget-object v1, p0, Lma/y;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object p0, p0, Lma/y;->h:Ljava/util/Comparator;

    packed-switch v0, :pswitch_data_0

    goto :goto_3

    :pswitch_0
    invoke-interface {p0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    check-cast p1, Lha/e;

    invoke-static {v1, p1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->b(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lha/e;)Ljava/lang/String;

    move-result-object p0

    check-cast p2, Lha/e;

    invoke-static {v1, p2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->b(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lha/e;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lgi/k;->q(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    :goto_0
    return p0

    :pswitch_1
    invoke-interface {p0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    check-cast p1, Lha/e;

    invoke-static {v1, p1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->b(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lha/e;)Ljava/lang/String;

    move-result-object p0

    check-cast p2, Lha/e;

    invoke-static {v1, p2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->b(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lha/e;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lgi/k;->q(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    :goto_1
    return p0

    :pswitch_2
    invoke-interface {p0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_2

    :cond_2
    check-cast p1, Lha/e;

    invoke-static {v1, p1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->e(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lha/e;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    check-cast p2, Lha/e;

    invoke-static {v1, p2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->e(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lha/e;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1}, Lgi/k;->q(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    :goto_2
    return p0

    :goto_3
    invoke-interface {p0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_4

    :cond_3
    check-cast p1, Lha/e;

    invoke-static {v1, p1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->e(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lha/e;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    check-cast p2, Lha/e;

    invoke-static {v1, p2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->e(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lha/e;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1}, Lgi/k;->q(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    :goto_4
    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
