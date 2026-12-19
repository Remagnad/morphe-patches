.class public final Lpf/a1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# static fields
.field public static final h:Lpf/a1;

.field public static final i:Lpf/a1;

.field public static final j:Lpf/a1;

.field public static final k:Lpf/a1;

.field public static final l:Lpf/a1;

.field public static final m:Lpf/a1;

.field public static final n:Lpf/a1;

.field public static final o:Lpf/a1;

.field public static final p:Lpf/a1;


# instance fields
.field public final synthetic e:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lpf/a1;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lpf/a1;-><init>(I)V

    sput-object v0, Lpf/a1;->h:Lpf/a1;

    new-instance v0, Lpf/a1;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lpf/a1;-><init>(I)V

    sput-object v0, Lpf/a1;->i:Lpf/a1;

    new-instance v0, Lpf/a1;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lpf/a1;-><init>(I)V

    sput-object v0, Lpf/a1;->j:Lpf/a1;

    new-instance v0, Lpf/a1;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lpf/a1;-><init>(I)V

    sput-object v0, Lpf/a1;->k:Lpf/a1;

    new-instance v0, Lpf/a1;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lpf/a1;-><init>(I)V

    sput-object v0, Lpf/a1;->l:Lpf/a1;

    new-instance v0, Lpf/a1;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lpf/a1;-><init>(I)V

    sput-object v0, Lpf/a1;->m:Lpf/a1;

    new-instance v0, Lpf/a1;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lpf/a1;-><init>(I)V

    sput-object v0, Lpf/a1;->n:Lpf/a1;

    new-instance v0, Lpf/a1;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Lpf/a1;-><init>(I)V

    sput-object v0, Lpf/a1;->o:Lpf/a1;

    new-instance v0, Lpf/a1;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lpf/a1;-><init>(I)V

    sput-object v0, Lpf/a1;->p:Lpf/a1;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lpf/a1;->e:I

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a()Lhn/g;
    .locals 0

    iget p0, p0, Lpf/a1;->e:I

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    sget-object p0, Lkn/t;->a:Lkn/s;

    return-object p0

    :pswitch_1
    sget-object p0, Lkn/n;->a:Ljn/v0;

    return-object p0

    :pswitch_2
    sget-object p0, Lkn/p;->a:Lhn/h;

    return-object p0

    :pswitch_3
    sget-object p0, Lkn/w;->a:Lhn/h;

    return-object p0

    :goto_0
    sget-object p0, Lkn/f;->a:Lkn/e;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lpf/a1;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lpf/a1;->a()Lhn/g;

    move-result-object p0

    return-object p0

    :pswitch_1
    invoke-virtual {p0}, Lpf/a1;->a()Lhn/g;

    move-result-object p0

    return-object p0

    :pswitch_2
    invoke-virtual {p0}, Lpf/a1;->a()Lhn/g;

    move-result-object p0

    return-object p0

    :pswitch_3
    invoke-virtual {p0}, Lpf/a1;->a()Lhn/g;

    move-result-object p0

    return-object p0

    :pswitch_4
    return-object v0

    :goto_0
    invoke-virtual {p0}, Lpf/a1;->a()Lhn/g;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
