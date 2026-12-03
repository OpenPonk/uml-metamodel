"
An ActivityEdge is an abstract class for directed connections between two ActivityNodes.
"
Class {
	#name : 'OPUMLActivityEdge',
	#superclass : 'OPUMLElement',
	#instVars : [
		'activity',
		'guard',
		'inPartitions',
		'inStructuredNode',
		'interrupts',
		'redefinedEdges',
		'source',
		'target',
		'weight'
	],
	#category : 'OpenPonk-UML-Metamodel-Activities',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Activities'
}

{ #category : 'accessing' }
OPUMLActivityEdge >> activity [
	"The Activity containing the ActivityEdge, if it is directly owned by an Activity."
	^ activity
]

{ #category : 'accessing' }
OPUMLActivityEdge >> activity: anActivity [
	"The Activity containing the ActivityEdge, if it is directly owned by an Activity."
	| anOldActivity |
	anOldActivity := activity.
	activity := anActivity.
	(OPUMLToOneLink on: self identity slot: #activity:)
		oppositeToMany: #edges;
		updateFrom: anOldActivity to: activity
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityEdge >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityEdge >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing' }
OPUMLActivityEdge >> guard [
	"A ValueSpecification that is evaluated to determine if a token can traverse the ActivityEdge. If an ActivityEdge has no guard, then there is no restriction on tokens traversing the edge."
	^ guard
]

{ #category : 'accessing' }
OPUMLActivityEdge >> guard: aValueSpecification [
	"A ValueSpecification that is evaluated to determine if a token can traverse the ActivityEdge. If an ActivityEdge has no guard, then there is no restriction on tokens traversing the edge."
	| anOldGuard |
	anOldGuard := guard.
	guard := aValueSpecification.
	(OPUMLToOneLink on: self identity slot: #guard:)
		beComposite;
		updateFrom: anOldGuard to: guard
]

{ #category : 'accessing' }
OPUMLActivityEdge >> inGroups [
	"ActivityGroups containing the ActivityEdge."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity inGroups ].
	collectedElements := OrderedCollection new.
	self inPartitions do: [ :each | collectedElements addIfNotPresent: each ].
	self inStructuredNode ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing' }
OPUMLActivityEdge >> inPartitions [
	"ActivityPartitions containing the ActivityEdge."
	^ inPartitions ifNil: [ inPartitions := OPUMLManyToManyLinks on: self identity opposite: #edges ]
]

{ #category : 'accessing' }
OPUMLActivityEdge >> inPartitions: anActivityPartition [
	"ActivityPartitions containing the ActivityEdge."
	self inPartitions replaceAllWith: anActivityPartition
]

{ #category : 'accessing' }
OPUMLActivityEdge >> inStructuredNode [
	"The StructuredActivityNode containing the ActivityEdge, if it is owned by a StructuredActivityNode."
	^ inStructuredNode
]

{ #category : 'accessing' }
OPUMLActivityEdge >> inStructuredNode: aStructuredActivityNode [
	"The StructuredActivityNode containing the ActivityEdge, if it is owned by a StructuredActivityNode."
	| anOldInStructuredNode |
	anOldInStructuredNode := inStructuredNode.
	inStructuredNode := aStructuredActivityNode.
	(OPUMLToOneLink on: self identity slot: #inStructuredNode:)
		oppositeToMany: #edges;
		updateFrom: anOldInStructuredNode to: inStructuredNode
]

{ #category : 'initialization' }
OPUMLActivityEdge >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #RedefinableElement.
	}
]

{ #category : 'initialization' }
OPUMLActivityEdge >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RedefinableElement put: (OPUMLRedefinableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ActivityEdge put: self.
]

{ #category : 'accessing' }
OPUMLActivityEdge >> interrupts [
	"The InterruptibleActivityRegion for which this ActivityEdge is an interruptingEdge."
	^ interrupts
]

{ #category : 'accessing' }
OPUMLActivityEdge >> interrupts: anInterruptibleActivityRegion [
	"The InterruptibleActivityRegion for which this ActivityEdge is an interruptingEdge."
	| anOldInterrupts |
	anOldInterrupts := interrupts.
	interrupts := anInterruptibleActivityRegion.
	(OPUMLToOneLink on: self identity slot: #interrupts:)
		oppositeToMany: #interruptingEdges;
		updateFrom: anOldInterrupts to: interrupts
]

{ #category : 'operations - stubs' }
OPUMLActivityEdge >> isConsistentWithStub [
	""
	
	"{OCL} result = (redefiningElement.oclIsKindOf(ActivityEdge))"
	
	self notYetImplemented

]

{ #category : 'accessing - RedefinableElement' }
OPUMLActivityEdge >> isLeaf [
	^ (sharedGeneralizations at: #RedefinableElement) isLeaf
]

{ #category : 'accessing - RedefinableElement' }
OPUMLActivityEdge >> isLeaf: aBoolean [
	(sharedGeneralizations at: #RedefinableElement) isLeaf: aBoolean
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityEdge >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityEdge >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityEdge >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityEdge >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityEdge >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLActivityEdge >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self guard ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self weight ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityEdge >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing' }
OPUMLActivityEdge >> redefinedEdges [
	"ActivityEdges from a generalization of the Activity containing this ActivityEdge that are redefined by this ActivityEdge."
	^ redefinedEdges ifNil: [ redefinedEdges := OrderedCollection new ]
]

{ #category : 'accessing' }
OPUMLActivityEdge >> redefinedEdges: anActivityEdge [
	"ActivityEdges from a generalization of the Activity containing this ActivityEdge that are redefined by this ActivityEdge."
	redefinedEdges := anActivityEdge
]

{ #category : 'accessing - RedefinableElement' }
OPUMLActivityEdge >> redefinedElements [
	"The RedefinableElement that is being redefined by this element."
	self == self identity ifFalse: [ ^ self identity redefinedElements ].
	^ self redefinedEdges asArray
]

{ #category : 'accessing - RedefinableElement' }
OPUMLActivityEdge >> redefinitionContexts [
	"The contexts that this element may be redefined from."
	self == self identity ifFalse: [ ^ self identity redefinitionContexts ].
	^ #(  )
]

{ #category : 'accessing' }
OPUMLActivityEdge >> source [
	"The ActivityNode from which tokens are taken when they traverse the ActivityEdge."
	^ source
]

{ #category : 'accessing' }
OPUMLActivityEdge >> source: anActivityNode [
	"The ActivityNode from which tokens are taken when they traverse the ActivityEdge."
	| anOldSource |
	anOldSource := source.
	source := anActivityNode.
	(OPUMLToOneLink on: self identity slot: #source:)
		oppositeToMany: #outgoings;
		updateFrom: anOldSource to: source
]

{ #category : 'accessing' }
OPUMLActivityEdge >> target [
	"The ActivityNode to which tokens are put when they traverse the ActivityEdge."
	^ target
]

{ #category : 'accessing' }
OPUMLActivityEdge >> target: anActivityNode [
	"The ActivityNode to which tokens are put when they traverse the ActivityEdge."
	| anOldTarget |
	anOldTarget := target.
	target := anActivityNode.
	(OPUMLToOneLink on: self identity slot: #target:)
		oppositeToMany: #incomings;
		updateFrom: anOldTarget to: target
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityEdge >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityEdge >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]

{ #category : 'accessing' }
OPUMLActivityEdge >> weight [
	"The minimum number of tokens that must traverse the ActivityEdge at the same time. If no weight is specified, this is equivalent to specifying a constant value of 1."
	^ weight
]

{ #category : 'accessing' }
OPUMLActivityEdge >> weight: aValueSpecification [
	"The minimum number of tokens that must traverse the ActivityEdge at the same time. If no weight is specified, this is equivalent to specifying a constant value of 1."
	| anOldWeight |
	anOldWeight := weight.
	weight := aValueSpecification.
	(OPUMLToOneLink on: self identity slot: #weight:)
		beComposite;
		updateFrom: anOldWeight to: weight
]
