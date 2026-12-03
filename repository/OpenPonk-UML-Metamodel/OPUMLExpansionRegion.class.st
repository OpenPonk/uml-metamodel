"
An ExpansionRegion is a StructuredActivityNode that executes its content multiple times corresponding to elements of input collection(s).
"
Class {
	#name : 'OPUMLExpansionRegion',
	#superclass : 'OPUMLElement',
	#instVars : [
		'inputElements',
		'outputElements',
		'mode'
	],
	#category : 'OpenPonk-UML-Metamodel-Actions',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Actions'
}

{ #category : 'accessing - StructuredActivityNode' }
OPUMLExpansionRegion >> activity [
	^ (sharedGeneralizations at: #StructuredActivityNode) activity
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLExpansionRegion >> activity: anActivity [
	(sharedGeneralizations at: #StructuredActivityNode) activity: anActivity
]

{ #category : 'accessing - NamedElement' }
OPUMLExpansionRegion >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLExpansionRegion >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing - ActivityGroup' }
OPUMLExpansionRegion >> containedEdges [
	"ActivityEdges immediately contained in the ActivityGroup."
	self == self identity ifFalse: [ ^ self identity containedEdges ].
	^ self edges asArray
]

{ #category : 'accessing - ActivityGroup' }
OPUMLExpansionRegion >> containedNodes [
	"ActivityNodes immediately contained in the ActivityGroup."
	self == self identity ifFalse: [ ^ self identity containedNodes ].
	^ self nodes asArray
]

{ #category : 'accessing - Action' }
OPUMLExpansionRegion >> context [
	^ (sharedGeneralizations at: #Action) context
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLExpansionRegion >> edges [
	^ (sharedGeneralizations at: #StructuredActivityNode) edges
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLExpansionRegion >> edges: anActivityEdge [
	(sharedGeneralizations at: #StructuredActivityNode) edges: anActivityEdge
]

{ #category : 'accessing - Namespace' }
OPUMLExpansionRegion >> elementImports [
	^ (sharedGeneralizations at: #Namespace) elementImports
]

{ #category : 'accessing - Namespace' }
OPUMLExpansionRegion >> elementImports: anElementImport [
	(sharedGeneralizations at: #Namespace) elementImports: anElementImport
]

{ #category : 'accessing - ExecutableNode' }
OPUMLExpansionRegion >> handlers [
	^ (sharedGeneralizations at: #ExecutableNode) handlers
]

{ #category : 'accessing - ExecutableNode' }
OPUMLExpansionRegion >> handlers: anExceptionHandler [
	(sharedGeneralizations at: #ExecutableNode) handlers: anExceptionHandler
]

{ #category : 'accessing - Namespace' }
OPUMLExpansionRegion >> importedMembers [
	^ (sharedGeneralizations at: #Namespace) importedMembers
]

{ #category : 'accessing - ActivityGroup' }
OPUMLExpansionRegion >> inActivity [
	^ (sharedGeneralizations at: #ActivityGroup) inActivity
]

{ #category : 'accessing - ActivityGroup' }
OPUMLExpansionRegion >> inActivity: anActivity [
	(sharedGeneralizations at: #ActivityGroup) inActivity: anActivity
]

{ #category : 'accessing - ActivityNode' }
OPUMLExpansionRegion >> inGroups [
	"ActivityGroups containing the ActivityNode."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity inGroups ].
	collectedElements := OrderedCollection new.
	self inInterruptibleRegions do: [ :each | collectedElements addIfNotPresent: each ].
	self inPartitions do: [ :each | collectedElements addIfNotPresent: each ].
	self inStructuredNode ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing - ActivityNode' }
OPUMLExpansionRegion >> inInterruptibleRegions [
	^ (sharedGeneralizations at: #ActivityNode) inInterruptibleRegions
]

{ #category : 'accessing - ActivityNode' }
OPUMLExpansionRegion >> inInterruptibleRegions: anInterruptibleActivityRegion [
	(sharedGeneralizations at: #ActivityNode) inInterruptibleRegions: anInterruptibleActivityRegion
]

{ #category : 'accessing - ActivityNode' }
OPUMLExpansionRegion >> inPartitions [
	^ (sharedGeneralizations at: #ActivityNode) inPartitions
]

{ #category : 'accessing - ActivityNode' }
OPUMLExpansionRegion >> inPartitions: anActivityPartition [
	(sharedGeneralizations at: #ActivityNode) inPartitions: anActivityPartition
]

{ #category : 'accessing - ActivityNode' }
OPUMLExpansionRegion >> inStructuredNode [
	^ (sharedGeneralizations at: #ActivityNode) inStructuredNode
]

{ #category : 'accessing - ActivityNode' }
OPUMLExpansionRegion >> inStructuredNode: aStructuredActivityNode [
	(sharedGeneralizations at: #ActivityNode) inStructuredNode: aStructuredActivityNode
]

{ #category : 'accessing - ActivityNode' }
OPUMLExpansionRegion >> incomings [
	^ (sharedGeneralizations at: #ActivityNode) incomings
]

{ #category : 'accessing - ActivityNode' }
OPUMLExpansionRegion >> incomings: anActivityEdge [
	(sharedGeneralizations at: #ActivityNode) incomings: anActivityEdge
]

{ #category : 'initialization' }
OPUMLExpansionRegion >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #StructuredActivityNode.
	}
]

{ #category : 'initialization' }
OPUMLExpansionRegion >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RedefinableElement put: (OPUMLRedefinableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ActivityNode put: (OPUMLActivityNode newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ExecutableNode put: (OPUMLExecutableNode newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Namespace put: (OPUMLNamespace newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ActivityGroup put: (OPUMLActivityGroup newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Action put: (OPUMLAction newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #StructuredActivityNode put: (OPUMLStructuredActivityNode newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ExpansionRegion put: self.
]

{ #category : 'accessing' }
OPUMLExpansionRegion >> inputElements [
	"The ExpansionNodes that hold the input collections for the ExpansionRegion."
	^ inputElements ifNil: [ inputElements := OPUMLToManyLinks on: self identity opposite: #regionAsInput: ]
]

{ #category : 'accessing' }
OPUMLExpansionRegion >> inputElements: anExpansionNode [
	"The ExpansionNodes that hold the input collections for the ExpansionRegion."
	self inputElements replaceAllWith: anExpansionNode
]

{ #category : 'accessing - Action' }
OPUMLExpansionRegion >> inputs [
	"The ordered set of InputPins representing the inputs to the Action."
	self == self identity ifFalse: [ ^ self identity inputs ].
	^ self structuredNodeInputs asArray
]

{ #category : 'accessing - RedefinableElement' }
OPUMLExpansionRegion >> isLeaf [
	^ (sharedGeneralizations at: #RedefinableElement) isLeaf
]

{ #category : 'accessing - RedefinableElement' }
OPUMLExpansionRegion >> isLeaf: aBoolean [
	(sharedGeneralizations at: #RedefinableElement) isLeaf: aBoolean
]

{ #category : 'accessing - Action' }
OPUMLExpansionRegion >> isLocallyReentrant [
	^ (sharedGeneralizations at: #Action) isLocallyReentrant
]

{ #category : 'accessing - Action' }
OPUMLExpansionRegion >> isLocallyReentrant: aBoolean [
	(sharedGeneralizations at: #Action) isLocallyReentrant: aBoolean
]

{ #category : 'accessing - Action' }
OPUMLExpansionRegion >> localPostconditions [
	^ (sharedGeneralizations at: #Action) localPostconditions
]

{ #category : 'accessing - Action' }
OPUMLExpansionRegion >> localPostconditions: aConstraint [
	(sharedGeneralizations at: #Action) localPostconditions: aConstraint
]

{ #category : 'accessing - Action' }
OPUMLExpansionRegion >> localPreconditions [
	^ (sharedGeneralizations at: #Action) localPreconditions
]

{ #category : 'accessing - Action' }
OPUMLExpansionRegion >> localPreconditions: aConstraint [
	(sharedGeneralizations at: #Action) localPreconditions: aConstraint
]

{ #category : 'accessing - Namespace' }
OPUMLExpansionRegion >> members [
	"A collection of NamedElements identifiable within the Namespace, either by being owned or by being introduced by importing or inheritance."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity members ].
	collectedElements := OrderedCollection new.
	self importedMembers do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self variables do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing' }
OPUMLExpansionRegion >> mode [
	"The mode in which the ExpansionRegion executes its contents. If parallel, executions are concurrent. If iterative, executions are sequential. If stream, a stream of values flows into a single execution."
	^ mode ifNil: [ mode := OPUMLExpansionKind new iterative ]
]

{ #category : 'accessing' }
OPUMLExpansionRegion >> mode: anExpansionKind [
	"The mode in which the ExpansionRegion executes its contents. If parallel, executions are concurrent. If iterative, executions are sequential. If stream, a stream of values flows into a single execution."
	mode := anExpansionKind
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLExpansionRegion >> mustIsolate [
	^ (sharedGeneralizations at: #StructuredActivityNode) mustIsolate
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLExpansionRegion >> mustIsolate: aBoolean [
	(sharedGeneralizations at: #StructuredActivityNode) mustIsolate: aBoolean
]

{ #category : 'accessing - NamedElement' }
OPUMLExpansionRegion >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLExpansionRegion >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLExpansionRegion >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLExpansionRegion >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLExpansionRegion >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLExpansionRegion >> nodes [
	^ (sharedGeneralizations at: #StructuredActivityNode) nodes
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLExpansionRegion >> nodes: anActivityNode [
	(sharedGeneralizations at: #StructuredActivityNode) nodes: anActivityNode
]

{ #category : 'accessing - ActivityNode' }
OPUMLExpansionRegion >> outgoings [
	^ (sharedGeneralizations at: #ActivityNode) outgoings
]

{ #category : 'accessing - ActivityNode' }
OPUMLExpansionRegion >> outgoings: anActivityEdge [
	(sharedGeneralizations at: #ActivityNode) outgoings: anActivityEdge
]

{ #category : 'accessing' }
OPUMLExpansionRegion >> outputElements [
	"The ExpansionNodes that form the output collections of the ExpansionRegion."
	^ outputElements ifNil: [ outputElements := OPUMLToManyLinks on: self identity opposite: #regionAsOutput: ]
]

{ #category : 'accessing' }
OPUMLExpansionRegion >> outputElements: anExpansionNode [
	"The ExpansionNodes that form the output collections of the ExpansionRegion."
	self outputElements replaceAllWith: anExpansionNode
]

{ #category : 'accessing - Action' }
OPUMLExpansionRegion >> outputs [
	"The ordered set of OutputPins representing outputs from the Action."
	self == self identity ifFalse: [ ^ self identity outputs ].
	^ self structuredNodeOutputs asArray
]

{ #category : 'accessing' }
OPUMLExpansionRegion >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self edges do: [ :each | collectedElements addIfNotPresent: each ].
	self elementImports do: [ :each | collectedElements addIfNotPresent: each ].
	self handlers do: [ :each | collectedElements addIfNotPresent: each ].
	self localPostconditions do: [ :each | collectedElements addIfNotPresent: each ].
	self localPreconditions do: [ :each | collectedElements addIfNotPresent: each ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self nodes do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self packageImports do: [ :each | collectedElements addIfNotPresent: each ].
	self structuredNodeInputs do: [ :each | collectedElements addIfNotPresent: each ].
	self structuredNodeOutputs do: [ :each | collectedElements addIfNotPresent: each ].
	self variables do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Namespace' }
OPUMLExpansionRegion >> ownedMembers [
	"A collection of NamedElements owned by the Namespace."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedMembers ].
	collectedElements := OrderedCollection new.
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self variables do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Namespace' }
OPUMLExpansionRegion >> ownedRules [
	^ (sharedGeneralizations at: #Namespace) ownedRules
]

{ #category : 'accessing - Namespace' }
OPUMLExpansionRegion >> ownedRules: aConstraint [
	(sharedGeneralizations at: #Namespace) ownedRules: aConstraint
]

{ #category : 'accessing - Namespace' }
OPUMLExpansionRegion >> packageImports [
	^ (sharedGeneralizations at: #Namespace) packageImports
]

{ #category : 'accessing - Namespace' }
OPUMLExpansionRegion >> packageImports: aPackageImport [
	(sharedGeneralizations at: #Namespace) packageImports: aPackageImport
]

{ #category : 'accessing - NamedElement' }
OPUMLExpansionRegion >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - RedefinableElement' }
OPUMLExpansionRegion >> redefinedElements [
	"The RedefinableElement that is being redefined by this element."
	self == self identity ifFalse: [ ^ self identity redefinedElements ].
	^ self redefinedNodes asArray
]

{ #category : 'accessing - ActivityNode' }
OPUMLExpansionRegion >> redefinedNodes [
	^ (sharedGeneralizations at: #ActivityNode) redefinedNodes
]

{ #category : 'accessing - ActivityNode' }
OPUMLExpansionRegion >> redefinedNodes: anActivityNode [
	(sharedGeneralizations at: #ActivityNode) redefinedNodes: anActivityNode
]

{ #category : 'accessing - RedefinableElement' }
OPUMLExpansionRegion >> redefinitionContexts [
	"The contexts that this element may be redefined from."
	self == self identity ifFalse: [ ^ self identity redefinitionContexts ].
	^ #(  )
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLExpansionRegion >> structuredNodeInputs [
	^ (sharedGeneralizations at: #StructuredActivityNode) structuredNodeInputs
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLExpansionRegion >> structuredNodeInputs: anInputPin [
	(sharedGeneralizations at: #StructuredActivityNode) structuredNodeInputs: anInputPin
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLExpansionRegion >> structuredNodeOutputs [
	^ (sharedGeneralizations at: #StructuredActivityNode) structuredNodeOutputs
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLExpansionRegion >> structuredNodeOutputs: anOutputPin [
	(sharedGeneralizations at: #StructuredActivityNode) structuredNodeOutputs: anOutputPin
]

{ #category : 'accessing - ActivityGroup' }
OPUMLExpansionRegion >> subgroups [
	"Other ActivityGroups immediately contained in this ActivityGroup."
	self == self identity ifFalse: [ ^ self identity subgroups ].
	^ #(  )
]

{ #category : 'accessing - ActivityGroup' }
OPUMLExpansionRegion >> superGroup [
	"The ActivityGroup immediately containing this ActivityGroup, if it is directly owned by another ActivityGroup."
	self == self identity ifFalse: [ ^ self identity superGroup ].
	^ nil
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLExpansionRegion >> variables [
	^ (sharedGeneralizations at: #StructuredActivityNode) variables
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLExpansionRegion >> variables: aVariable [
	(sharedGeneralizations at: #StructuredActivityNode) variables: aVariable
]

{ #category : 'accessing - NamedElement' }
OPUMLExpansionRegion >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLExpansionRegion >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]
