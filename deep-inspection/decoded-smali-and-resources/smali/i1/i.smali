.class public final Li1/i;
.super Landroidx/datastore/preferences/protobuf/z;
.source "SourceFile"


# static fields
.field public static final BOOLEAN_FIELD_NUMBER:I = 0x1

.field private static final DEFAULT_INSTANCE:Li1/i;

.field public static final DOUBLE_FIELD_NUMBER:I = 0x7

.field public static final FLOAT_FIELD_NUMBER:I = 0x2

.field public static final INTEGER_FIELD_NUMBER:I = 0x3

.field public static final LONG_FIELD_NUMBER:I = 0x4

.field private static volatile PARSER:Landroidx/datastore/preferences/protobuf/y0; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/datastore/preferences/protobuf/y0;"
        }
    .end annotation
.end field

.field public static final STRING_FIELD_NUMBER:I = 0x5

.field public static final STRING_SET_FIELD_NUMBER:I = 0x6


# instance fields
.field private bitField0_:I

.field private valueCase_:I

.field private value_:Ljava/lang/Object;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Li1/i;

    invoke-direct {v0}, Li1/i;-><init>()V

    sput-object v0, Li1/i;->DEFAULT_INSTANCE:Li1/i;

    const-class v1, Li1/i;

    invoke-static {v1, v0}, Landroidx/datastore/preferences/protobuf/z;->h(Ljava/lang/Class;Landroidx/datastore/preferences/protobuf/z;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroidx/datastore/preferences/protobuf/z;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Li1/i;->valueCase_:I

    return-void
.end method

.method public static i(Li1/i;J)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Li1/i;->valueCase_:I

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Li1/i;->value_:Ljava/lang/Object;

    return-void
.end method

.method public static j(Li1/i;Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x5

    iput v0, p0, Li1/i;->valueCase_:I

    iput-object p1, p0, Li1/i;->value_:Ljava/lang/Object;

    return-void
.end method

.method public static k(Li1/i;Li1/f;)V
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Landroidx/datastore/preferences/protobuf/w;->a()Landroidx/datastore/preferences/protobuf/z;

    move-result-object p1

    iput-object p1, p0, Li1/i;->value_:Ljava/lang/Object;

    const/4 p1, 0x6

    iput p1, p0, Li1/i;->valueCase_:I

    return-void
.end method

.method public static l(Li1/i;D)V
    .locals 1

    const/4 v0, 0x7

    iput v0, p0, Li1/i;->valueCase_:I

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, p0, Li1/i;->value_:Ljava/lang/Object;

    return-void
.end method

.method public static synthetic m()Li1/i;
    .locals 1

    sget-object v0, Li1/i;->DEFAULT_INSTANCE:Li1/i;

    return-object v0
.end method

.method public static n(Li1/i;Z)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Li1/i;->valueCase_:I

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Li1/i;->value_:Ljava/lang/Object;

    return-void
.end method

.method public static o(Li1/i;F)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Li1/i;->valueCase_:I

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Li1/i;->value_:Ljava/lang/Object;

    return-void
.end method

.method public static p(Li1/i;I)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Li1/i;->valueCase_:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Li1/i;->value_:Ljava/lang/Object;

    return-void
.end method

.method public static r()Li1/i;
    .locals 1

    sget-object v0, Li1/i;->DEFAULT_INSTANCE:Li1/i;

    return-object v0
.end method

.method public static z()Li1/h;
    .locals 2

    sget-object v0, Li1/i;->DEFAULT_INSTANCE:Li1/i;

    sget-object v1, Landroidx/datastore/preferences/protobuf/y;->k:Landroidx/datastore/preferences/protobuf/y;

    invoke-virtual {v0, v1}, Li1/i;->d(Landroidx/datastore/preferences/protobuf/y;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/datastore/preferences/protobuf/w;

    check-cast v0, Li1/h;

    return-object v0
.end method


# virtual methods
.method public final d(Landroidx/datastore/preferences/protobuf/y;)Ljava/lang/Object;
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    const/4 p1, 0x1

    packed-switch p0, :pswitch_data_0

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_0
    sget-object p0, Li1/i;->PARSER:Landroidx/datastore/preferences/protobuf/y0;

    if-nez p0, :cond_1

    const-class p1, Li1/i;

    monitor-enter p1

    :try_start_0
    sget-object p0, Li1/i;->PARSER:Landroidx/datastore/preferences/protobuf/y0;

    if-nez p0, :cond_0

    new-instance p0, Landroidx/datastore/preferences/protobuf/x;

    invoke-direct {p0}, Landroidx/datastore/preferences/protobuf/x;-><init>()V

    sput-object p0, Li1/i;->PARSER:Landroidx/datastore/preferences/protobuf/y0;

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit p1

    goto :goto_2

    :goto_1
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_2
    return-object p0

    :pswitch_1
    sget-object p0, Li1/i;->DEFAULT_INSTANCE:Li1/i;

    return-object p0

    :pswitch_2
    new-instance p0, Li1/h;

    invoke-direct {p0}, Li1/h;-><init>()V

    return-object p0

    :pswitch_3
    new-instance p0, Li1/i;

    invoke-direct {p0}, Li1/i;-><init>()V

    return-object p0

    :pswitch_4
    const/4 p0, 0x4

    new-array p0, p0, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "value_"

    aput-object v1, p0, v0

    const-string v0, "valueCase_"

    aput-object v0, p0, p1

    const/4 p1, 0x2

    const-string v0, "bitField0_"

    aput-object v0, p0, p1

    const/4 p1, 0x3

    const-class v0, Li1/g;

    aput-object v0, p0, p1

    const-string p1, "\u0001\u0007\u0001\u0001\u0001\u0007\u0007\u0000\u0000\u0000\u0001:\u0000\u00024\u0000\u00037\u0000\u00045\u0000\u0005;\u0000\u0006<\u0000\u00073\u0000"

    sget-object v0, Li1/i;->DEFAULT_INSTANCE:Li1/i;

    new-instance v1, Landroidx/datastore/preferences/protobuf/b1;

    invoke-direct {v1, v0, p1, p0}, Landroidx/datastore/preferences/protobuf/b1;-><init>(Landroidx/datastore/preferences/protobuf/z;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1

    :pswitch_5
    const/4 p0, 0x0

    return-object p0

    :pswitch_6
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final q()Z
    .locals 2

    iget v0, p0, Li1/i;->valueCase_:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Li1/i;->value_:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final s()D
    .locals 2

    iget v0, p0, Li1/i;->valueCase_:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Li1/i;->value_:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final t()F
    .locals 2

    iget v0, p0, Li1/i;->valueCase_:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Li1/i;->value_:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final u()I
    .locals 2

    iget v0, p0, Li1/i;->valueCase_:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Li1/i;->value_:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final v()J
    .locals 2

    iget v0, p0, Li1/i;->valueCase_:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Li1/i;->value_:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final w()Ljava/lang/String;
    .locals 2

    iget v0, p0, Li1/i;->valueCase_:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Li1/i;->value_:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method public final x()Li1/g;
    .locals 2

    iget v0, p0, Li1/i;->valueCase_:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Li1/i;->value_:Ljava/lang/Object;

    check-cast p0, Li1/g;

    return-object p0

    :cond_0
    invoke-static {}, Li1/g;->k()Li1/g;

    move-result-object p0

    return-object p0
.end method

.method public final y()I
    .locals 0

    iget p0, p0, Li1/i;->valueCase_:I

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    goto :goto_0

    :pswitch_0
    const/4 p0, 0x7

    goto :goto_0

    :pswitch_1
    const/4 p0, 0x6

    goto :goto_0

    :pswitch_2
    const/4 p0, 0x5

    goto :goto_0

    :pswitch_3
    const/4 p0, 0x4

    goto :goto_0

    :pswitch_4
    const/4 p0, 0x3

    goto :goto_0

    :pswitch_5
    const/4 p0, 0x2

    goto :goto_0

    :pswitch_6
    const/4 p0, 0x1

    goto :goto_0

    :pswitch_7
    const/16 p0, 0x8

    :goto_0
    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
