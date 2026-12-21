.class Lcom/freebuff/screenagent/AgentAccessibilityService$Candidate;
.super Ljava/lang/Object;
.source "AgentAccessibilityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/AgentAccessibilityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Candidate"
.end annotation


# instance fields
.field final bounds:Landroid/graphics/Rect;

.field final label:Ljava/lang/String;

.field final score:I

.field final sensitive:Z


# direct methods
.method constructor <init>(ILandroid/graphics/Rect;Ljava/lang/String;Z)V
    .locals 0

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 145
    iput p1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$Candidate;->score:I

    .line 146
    iput-object p2, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$Candidate;->bounds:Landroid/graphics/Rect;

    .line 147
    iput-object p3, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$Candidate;->label:Ljava/lang/String;

    .line 148
    iput-boolean p4, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$Candidate;->sensitive:Z

    .line 149
    return-void
.end method
