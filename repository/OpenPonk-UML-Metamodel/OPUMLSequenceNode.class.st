"
A SequenceNode is a StructuredActivityNode that executes a sequence of ExecutableNodes in order.
"
Class {
	#name : 'OPUMLSequenceNode',
	#superclass : 'OPUMLElement',
	#category : 'OpenPonk-UML-Metamodel-Actions',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Actions'
}

{ #category : 'accessing - StructuredActivityNode' }
OPUMLSequenceNode >> activity [
	^ (sharedGeneralizations at: #StructuredActivityNode) activity
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLSequenceNode >> activity: anActivity [
	(sharedGeneralizations at: #StructuredActivityNode) activity: anActivity
]

{ #category : 'accessing - NamedElement' }
OPUMLSequenceNode >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLSequenceNode >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing - ActivityGroup' }
OPUMLSequenceNode >> containedEdges [
	"ActivityEdges immediately contained in the ActivityGroup."
	self == self identity ifFalse: [ ^ self identity containedEdges ].
	^ self edges asArray
]

{ #category : 'accessing - ActivityGroup' }
OPUMLSequenceNode >> containedNodes [
	"ActivityNodes immediately contained in the ActivityGroup."
	self == self identity ifFalse: [ ^ self identity containedNodes ].
	^ self executableNodes asArray
]

{ #category : 'accessing - Action' }
OPUMLSequenceNode >> context [
	^ (sharedGeneralizations at: #Action) context
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLSequenceNode >> edges [
	^ (sharedGeneralizations at: #StructuredActivityNode) edges
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLSequenceNode >> edges: anActivityEdge [
	(sharedGeneralizations at: #StructuredActivityNode) edges: anActivityEdge
]

{ #category : 'accessing - Namespace' }
OPUMLSequenceNode >> elementImports [
	^ (sharedGeneralizations at: #Namespace) elementImports
]

{ #category : 'accessing - Namespace' }
OPUMLSequenceNode >> elementImports: anElementImport [
	(sharedGeneralizations at: #Namespace) elementImports: anElementImport
]

{ #category : 'accessing' }
OPUMLSequenceNode >> executableNodes [
	"The ordered set of ExecutableNodes to be sequenced."
	^ self nodes
]

{ #category : 'accessing' }
OPUMLSequenceNode >> executableNodes: anExecutableNode [
	"The ordered set of ExecutableNodes to be sequenced."
	self nodes: anExecutableNode
]

{ #category : 'accessing - ExecutableNode' }
OPUMLSequenceNode >> handlers [
	^ (sharedGeneralizations at: #ExecutableNode) handlers
]

{ #category : 'accessing - ExecutableNode' }
OPUMLSequenceNode >> handlers: anExceptionHandler [
	(sharedGeneralizations at: #ExecutableNode) handlers: anExceptionHandler
]

{ #category : 'accessing - Namespace' }
OPUMLSequenceNode >> importedMembers [
	^ (sharedGeneralizations at: #Namespace) importedMembers
]

{ #category : 'accessing - ActivityGroup' }
OPUMLSequenceNode >> inActivity [
	^ (sharedGeneralizations at: #ActivityGroup) inActivity
]

{ #category : 'accessing - ActivityGroup' }
OPUMLSequenceNode >> inActivity: anActivity [
	(sharedGeneralizations at: #ActivityGroup) inActivity: anActivity
]

{ #category : 'accessing - ActivityNode' }
OPUMLSequenceNode >> inGroups [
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
OPUMLSequenceNode >> inInterruptibleRegions [
	^ (sharedGeneralizations at: #ActivityNode) inInterruptibleRegions
]

{ #category : 'accessing - ActivityNode' }
OPUMLSequenceNode >> inInterruptibleRegions: anInterruptibleActivityRegion [
	(sharedGeneralizations at: #ActivityNode) inInterruptibleRegions: anInterruptibleActivityRegion
]

{ #category : 'accessing - ActivityNode' }
OPUMLSequenceNode >> inPartitions [
	^ (sharedGeneralizations at: #ActivityNode) inPartitions
]

{ #category : 'accessing - ActivityNode' }
OPUMLSequenceNode >> inPartitions: anActivityPartition [
	(sharedGeneralizations at: #ActivityNode) inPartitions: anActivityPartition
]

{ #category : 'accessing - ActivityNode' }
OPUMLSequenceNode >> inStructuredNode [
	^ (sharedGeneralizations at: #ActivityNode) inStructuredNode
]

{ #category : 'accessing - ActivityNode' }
OPUMLSequenceNode >> inStructuredNode: aStructuredActivityNode [
	(sharedGeneralizations at: #ActivityNode) inStructuredNode: aStructuredActivityNode
]

{ #category : 'accessing - ActivityNode' }
OPUMLSequenceNode >> incomings [
	^ (sharedGeneralizations at: #ActivityNode) incomings
]

{ #category : 'accessing - ActivityNode' }
OPUMLSequenceNode >> incomings: anActivityEdge [
	(sharedGeneralizations at: #ActivityNode) incomings: anActivityEdge
]

{ #category : 'initialization' }
OPUMLSequenceNode >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #StructuredActivityNode.
	}
]

{ #category : 'initialization' }
OPUMLSequenceNode >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RedefinableElement put: (OPUMLRedefinableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ActivityNode put: (OPUMLActivityNode newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ExecutableNode put: (OPUMLExecutableNode newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Namespace put: (OPUMLNamespace newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ActivityGroup put: (OPUMLActivityGroup newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Action put: (OPUMLAction newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #StructuredActivityNode put: (OPUMLStructuredActivityNode newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #SequenceNode put: self.
]

{ #category : 'accessing - Action' }
OPUMLSequenceNode >> inputs [
	"The ordered set of InputPins representing the inputs to the Action."
	self == self identity ifFalse: [ ^ self identity inputs ].
	^ self structuredNodeInputs asArray
]

{ #category : 'accessing - RedefinableElement' }
OPUMLSequenceNode >> isLeaf [
	^ (sharedGeneralizations at: #RedefinableElement) isLeaf
]

{ #category : 'accessing - RedefinableElement' }
OPUMLSequenceNode >> isLeaf: aBoolean [
	(sharedGeneralizations at: #RedefinableElement) isLeaf: aBoolean
]

{ #category : 'accessing - Action' }
OPUMLSequenceNode >> isLocallyReentrant [
	^ (sharedGeneralizations at: #Action) isLocallyReentrant
]

{ #category : 'accessing - Action' }
OPUMLSequenceNode >> isLocallyReentrant: aBoolean [
	(sharedGeneralizations at: #Action) isLocallyReentrant: aBoolean
]

{ #category : 'accessing - Action' }
OPUMLSequenceNode >> localPostconditions [
	^ (sharedGeneralizations at: #Action) localPostconditions
]

{ #category : 'accessing - Action' }
OPUMLSequenceNode >> localPostconditions: aConstraint [
	(sharedGeneralizations at: #Action) localPostconditions: aConstraint
]

{ #category : 'accessing - Action' }
OPUMLSequenceNode >> localPreconditions [
	^ (sharedGeneralizations at: #Action) localPreconditions
]

{ #category : 'accessing - Action' }
OPUMLSequenceNode >> localPreconditions: aConstraint [
	(sharedGeneralizations at: #Action) localPreconditions: aConstraint
]

{ #category : 'accessing - Namespace' }
OPUMLSequenceNode >> members [
	"A collection of NamedElements identifiable within the Namespace, either by being owned or by being introduced by importing or inheritance."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity members ].
	collectedElements := OrderedCollection new.
	self importedMembers do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self variables do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLSequenceNode >> mustIsolate [
	^ (sharedGeneralizations at: #StructuredActivityNode) mustIsolate
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLSequenceNode >> mustIsolate: aBoolean [
	(sharedGeneralizations at: #StructuredActivityNode) mustIsolate: aBoolean
]

{ #category : 'accessing - NamedElement' }
OPUMLSequenceNode >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLSequenceNode >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLSequenceNode >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLSequenceNode >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLSequenceNode >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLSequenceNode >> nodes [
	^ (sharedGeneralizations at: #StructuredActivityNode) nodes
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLSequenceNode >> nodes: anActivityNode [
	(sharedGeneralizations at: #StructuredActivityNode) nodes: anActivityNode
]

{ #category : 'accessing - ActivityNode' }
OPUMLSequenceNode >> outgoings [
	^ (sharedGeneralizations at: #ActivityNode) outgoings
]

{ #category : 'accessing - ActivityNode' }
OPUMLSequenceNode >> outgoings: anActivityEdge [
	(sharedGeneralizations at: #ActivityNode) outgoings: anActivityEdge
]

{ #category : 'accessing - Action' }
OPUMLSequenceNode >> outputs [
	"The ordered set of OutputPins representing outputs from the Action."
	self == self identity ifFalse: [ ^ self identity outputs ].
	^ self structuredNodeOutputs asArray
]

{ #category : 'accessing' }
OPUMLSequenceNode >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self edges do: [ :each | collectedElements addIfNotPresent: each ].
	self elementImports do: [ :each | collectedElements addIfNotPresent: each ].
	self executableNodes do: [ :each | collectedElements addIfNotPresent: each ].
	self handlers do: [ :each | collectedElements addIfNotPresent: each ].
	self localPostconditions do: [ :each | collectedElements addIfNotPresent: each ].
	self localPreconditions do: [ :each | collectedElements addIfNotPresent: each ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self packageImports do: [ :each | collectedElements addIfNotPresent: each ].
	self structuredNodeInputs do: [ :each | collectedElements addIfNotPresent: each ].
	self structuredNodeOutputs do: [ :each | collectedElements addIfNotPresent: each ].
	self variables do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Namespace' }
OPUMLSequenceNode >> ownedMembers [
	"A collection of NamedElements owned by the Namespace."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedMembers ].
	collectedElements := OrderedCollection new.
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self variables do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Namespace' }
OPUMLSequenceNode >> ownedRules [
	^ (sharedGeneralizations at: #Namespace) ownedRules
]

{ #category : 'accessing - Namespace' }
OPUMLSequenceNode >> ownedRules: aConstraint [
	(sharedGeneralizations at: #Namespace) ownedRules: aConstraint
]

{ #category : 'accessing - Namespace' }
OPUMLSequenceNode >> packageImports [
	^ (sharedGeneralizations at: #Namespace) packageImports
]

{ #category : 'accessing - Namespace' }
OPUMLSequenceNode >> packageImports: aPackageImport [
	(sharedGeneralizations at: #Namespace) packageImports: aPackageImport
]

{ #category : 'accessing - NamedElement' }
OPUMLSequenceNode >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - RedefinableElement' }
OPUMLSequenceNode >> redefinedElements [
	"The RedefinableElement that is being redefined by this element."
	self == self identity ifFalse: [ ^ self identity redefinedElements ].
	^ self redefinedNodes asArray
]

{ #category : 'accessing - ActivityNode' }
OPUMLSequenceNode >> redefinedNodes [
	^ (sharedGeneralizations at: #ActivityNode) redefinedNodes
]

{ #category : 'accessing - ActivityNode' }
OPUMLSequenceNode >> redefinedNodes: anActivityNode [
	(sharedGeneralizations at: #ActivityNode) redefinedNodes: anActivityNode
]

{ #category : 'accessing - RedefinableElement' }
OPUMLSequenceNode >> redefinitionContexts [
	"The contexts that this element may be redefined from."
	self == self identity ifFalse: [ ^ self identity redefinitionContexts ].
	^ #(  )
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLSequenceNode >> structuredNodeInputs [
	^ (sharedGeneralizations at: #StructuredActivityNode) structuredNodeInputs
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLSequenceNode >> structuredNodeInputs: anInputPin [
	(sharedGeneralizations at: #StructuredActivityNode) structuredNodeInputs: anInputPin
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLSequenceNode >> structuredNodeOutputs [
	^ (sharedGeneralizations at: #StructuredActivityNode) structuredNodeOutputs
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLSequenceNode >> structuredNodeOutputs: anOutputPin [
	(sharedGeneralizations at: #StructuredActivityNode) structuredNodeOutputs: anOutputPin
]

{ #category : 'accessing - ActivityGroup' }
OPUMLSequenceNode >> subgroups [
	"Other ActivityGroups immediately contained in this ActivityGroup."
	self == self identity ifFalse: [ ^ self identity subgroups ].
	^ #(  )
]

{ #category : 'accessing - ActivityGroup' }
OPUMLSequenceNode >> superGroup [
	"The ActivityGroup immediately containing this ActivityGroup, if it is directly owned by another ActivityGroup."
	self == self identity ifFalse: [ ^ self identity superGroup ].
	^ nil
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLSequenceNode >> variables [
	^ (sharedGeneralizations at: #StructuredActivityNode) variables
]

{ #category : 'accessing - StructuredActivityNode' }
OPUMLSequenceNode >> variables: aVariable [
	(sharedGeneralizations at: #StructuredActivityNode) variables: aVariable
]

{ #category : 'accessing - NamedElement' }
OPUMLSequenceNode >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLSequenceNode >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]
