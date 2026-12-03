"
ActivityNode is an abstract class for points in the flow of an Activity connected by ActivityEdges.
"
Class {
	#name : 'OPUMLActivityNode',
	#superclass : 'OPUMLElement',
	#instVars : [
		'activity',
		'inInterruptibleRegions',
		'inPartitions',
		'inStructuredNode',
		'incomings',
		'outgoings',
		'redefinedNodes'
	],
	#category : 'OpenPonk-UML-Metamodel-Activities',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Activities'
}

{ #category : 'accessing' }
OPUMLActivityNode >> activity [
	"The Activity containing the ActivityNode, if it is directly owned by an Activity."
	^ activity
]

{ #category : 'accessing' }
OPUMLActivityNode >> activity: anActivity [
	"The Activity containing the ActivityNode, if it is directly owned by an Activity."
	| anOldActivity |
	anOldActivity := activity.
	activity := anActivity.
	(OPUMLToOneLink on: self identity slot: #activity:)
		oppositeToMany: #nodes;
		updateFrom: anOldActivity to: activity
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityNode >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityNode >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'operations - stubs' }
OPUMLActivityNode >> containingActivityStub [
	"The Activity that directly or indirectly contains this ActivityNode."
	
	"{OCL} result = (if inStructuredNode<>null then inStructuredNode.containingActivity()
else activity
endif)"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLActivityNode >> inGroups [
	"ActivityGroups containing the ActivityNode."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity inGroups ].
	collectedElements := OrderedCollection new.
	self inInterruptibleRegions do: [ :each | collectedElements addIfNotPresent: each ].
	self inPartitions do: [ :each | collectedElements addIfNotPresent: each ].
	self inStructuredNode ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing' }
OPUMLActivityNode >> inInterruptibleRegions [
	"InterruptibleActivityRegions containing the ActivityNode."
	^ inInterruptibleRegions ifNil: [ inInterruptibleRegions := OPUMLManyToManyLinks on: self identity opposite: #nodes ]
]

{ #category : 'accessing' }
OPUMLActivityNode >> inInterruptibleRegions: anInterruptibleActivityRegion [
	"InterruptibleActivityRegions containing the ActivityNode."
	self inInterruptibleRegions replaceAllWith: anInterruptibleActivityRegion
]

{ #category : 'accessing' }
OPUMLActivityNode >> inPartitions [
	"ActivityPartitions containing the ActivityNode."
	^ inPartitions ifNil: [ inPartitions := OPUMLManyToManyLinks on: self identity opposite: #nodes ]
]

{ #category : 'accessing' }
OPUMLActivityNode >> inPartitions: anActivityPartition [
	"ActivityPartitions containing the ActivityNode."
	self inPartitions replaceAllWith: anActivityPartition
]

{ #category : 'accessing' }
OPUMLActivityNode >> inStructuredNode [
	"The StructuredActivityNode containing the ActvityNode, if it is directly owned by a StructuredActivityNode."
	^ inStructuredNode
]

{ #category : 'accessing' }
OPUMLActivityNode >> inStructuredNode: aStructuredActivityNode [
	"The StructuredActivityNode containing the ActvityNode, if it is directly owned by a StructuredActivityNode."
	| anOldInStructuredNode |
	anOldInStructuredNode := inStructuredNode.
	inStructuredNode := aStructuredActivityNode.
	(OPUMLToOneLink on: self identity slot: #inStructuredNode:)
		oppositeToMany: #nodes;
		updateFrom: anOldInStructuredNode to: inStructuredNode
]

{ #category : 'accessing' }
OPUMLActivityNode >> incomings [
	"ActivityEdges that have the ActivityNode as their target."
	^ incomings ifNil: [ incomings := OPUMLToManyLinks on: self identity opposite: #target: ]
]

{ #category : 'accessing' }
OPUMLActivityNode >> incomings: anActivityEdge [
	"ActivityEdges that have the ActivityNode as their target."
	self incomings replaceAllWith: anActivityEdge
]

{ #category : 'initialization' }
OPUMLActivityNode >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #RedefinableElement.
	}
]

{ #category : 'initialization' }
OPUMLActivityNode >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RedefinableElement put: (OPUMLRedefinableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ActivityNode put: self.
]

{ #category : 'operations - stubs' }
OPUMLActivityNode >> isConsistentWithStub [
	""
	
	"{OCL} result = (redefiningElement.oclIsKindOf(ActivityNode))"
	
	self notYetImplemented

]

{ #category : 'accessing - RedefinableElement' }
OPUMLActivityNode >> isLeaf [
	^ (sharedGeneralizations at: #RedefinableElement) isLeaf
]

{ #category : 'accessing - RedefinableElement' }
OPUMLActivityNode >> isLeaf: aBoolean [
	(sharedGeneralizations at: #RedefinableElement) isLeaf: aBoolean
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityNode >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityNode >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityNode >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityNode >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityNode >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLActivityNode >> outgoings [
	"ActivityEdges that have the ActivityNode as their source."
	^ outgoings ifNil: [ outgoings := OPUMLToManyLinks on: self identity opposite: #source: ]
]

{ #category : 'accessing' }
OPUMLActivityNode >> outgoings: anActivityEdge [
	"ActivityEdges that have the ActivityNode as their source."
	self outgoings replaceAllWith: anActivityEdge
]

{ #category : 'accessing' }
OPUMLActivityNode >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityNode >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - RedefinableElement' }
OPUMLActivityNode >> redefinedElements [
	"The RedefinableElement that is being redefined by this element."
	self == self identity ifFalse: [ ^ self identity redefinedElements ].
	^ self redefinedNodes asArray
]

{ #category : 'accessing' }
OPUMLActivityNode >> redefinedNodes [
	"ActivityNodes from a generalization of the Activity containining this ActivityNode that are redefined by this ActivityNode."
	^ redefinedNodes ifNil: [ redefinedNodes := OrderedCollection new ]
]

{ #category : 'accessing' }
OPUMLActivityNode >> redefinedNodes: anActivityNode [
	"ActivityNodes from a generalization of the Activity containining this ActivityNode that are redefined by this ActivityNode."
	redefinedNodes := anActivityNode
]

{ #category : 'accessing - RedefinableElement' }
OPUMLActivityNode >> redefinitionContexts [
	"The contexts that this element may be redefined from."
	self == self identity ifFalse: [ ^ self identity redefinitionContexts ].
	^ #(  )
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityNode >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityNode >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]
