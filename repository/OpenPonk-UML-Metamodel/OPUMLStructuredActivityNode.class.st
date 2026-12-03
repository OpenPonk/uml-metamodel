"
A StructuredActivityNode is an Action that is also an ActivityGroup and whose behavior is specified by the ActivityNodes and ActivityEdges it so contains. Unlike other kinds of ActivityGroup, a StructuredActivityNode owns the ActivityNodes and ActivityEdges it contains, and so a node or edge can only be directly contained in one StructuredActivityNode, though StructuredActivityNodes may be nested.
"
Class {
	#name : 'OPUMLStructuredActivityNode',
	#superclass : 'OPUMLElement',
	#instVars : [
		'activity',
		'mustIsolate',
		'nodes',
		'edges',
		'structuredNodeInputs',
		'variables',
		'structuredNodeOutputs'
	],
	#category : 'OpenPonk-UML-Metamodel-Actions',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Actions'
}

{ #category : 'accessing' }
OPUMLStructuredActivityNode >> activity [
	"The Activity immediately containing the StructuredActivityNode, if it is not contained in another StructuredActivityNode."
	^ activity
]

{ #category : 'accessing' }
OPUMLStructuredActivityNode >> activity: anActivity [
	"The Activity immediately containing the StructuredActivityNode, if it is not contained in another StructuredActivityNode."
	| anOldActivity |
	anOldActivity := activity.
	activity := anActivity.
	(OPUMLToOneLink on: self identity slot: #activity:)
		oppositeToMany: #structuredNodes;
		updateFrom: anOldActivity to: activity
]

{ #category : 'operations - stubs' }
OPUMLStructuredActivityNode >> allActionsStub [
	"Returns this StructuredActivityNode and all Actions contained in it."
	
	"{OCL} result = (node->select(oclIsKindOf(Action)).oclAsType(Action).allActions()->including(self)->asSet())"
	
	self notYetImplemented

]

{ #category : 'operations - stubs' }
OPUMLStructuredActivityNode >> allOwnedNodesStub [
	"Returns all the ActivityNodes contained directly or indirectly within this StructuredActivityNode, in addition to the Pins of the StructuredActivityNode."
	
	"{OCL} result = (self.Action::allOwnedNodes()->union(node)->union(node->select(oclIsKindOf(Action)).oclAsType(Action).allOwnedNodes())->asSet())"
	
	self notYetImplemented

]

{ #category : 'accessing - NamedElement' }
OPUMLStructuredActivityNode >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLStructuredActivityNode >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing - ActivityGroup' }
OPUMLStructuredActivityNode >> containedEdges [
	"ActivityEdges immediately contained in the ActivityGroup."
	self == self identity ifFalse: [ ^ self identity containedEdges ].
	^ self edges asArray
]

{ #category : 'accessing - ActivityGroup' }
OPUMLStructuredActivityNode >> containedNodes [
	"ActivityNodes immediately contained in the ActivityGroup."
	self == self identity ifFalse: [ ^ self identity containedNodes ].
	^ self nodes asArray
]

{ #category : 'operations - stubs' }
OPUMLStructuredActivityNode >> containingActivityStub [
	"The Activity that directly or indirectly contains this StructuredActivityNode (considered as an Action)."
	
	"{OCL} result = (self.Action::containingActivity())"
	
	self notYetImplemented

]

{ #category : 'accessing - Action' }
OPUMLStructuredActivityNode >> context [
	^ (sharedGeneralizations at: #Action) context
]

{ #category : 'accessing' }
OPUMLStructuredActivityNode >> edges [
	"The ActivityEdges immediately contained in the StructuredActivityNode."
	^ edges ifNil: [ edges := (OPUMLToManyLinks on: self identity opposite: #inStructuredNode:) slotSelector: #edges; beComposite; yourself ]
]

{ #category : 'accessing' }
OPUMLStructuredActivityNode >> edges: anActivityEdge [
	"The ActivityEdges immediately contained in the StructuredActivityNode."
	self edges replaceAllWith: anActivityEdge
]

{ #category : 'accessing - Namespace' }
OPUMLStructuredActivityNode >> elementImports [
	^ (sharedGeneralizations at: #Namespace) elementImports
]

{ #category : 'accessing - Namespace' }
OPUMLStructuredActivityNode >> elementImports: anElementImport [
	(sharedGeneralizations at: #Namespace) elementImports: anElementImport
]

{ #category : 'accessing - ExecutableNode' }
OPUMLStructuredActivityNode >> handlers [
	^ (sharedGeneralizations at: #ExecutableNode) handlers
]

{ #category : 'accessing - ExecutableNode' }
OPUMLStructuredActivityNode >> handlers: anExceptionHandler [
	(sharedGeneralizations at: #ExecutableNode) handlers: anExceptionHandler
]

{ #category : 'accessing - Namespace' }
OPUMLStructuredActivityNode >> importedMembers [
	^ (sharedGeneralizations at: #Namespace) importedMembers
]

{ #category : 'accessing - ActivityGroup' }
OPUMLStructuredActivityNode >> inActivity [
	^ (sharedGeneralizations at: #ActivityGroup) inActivity
]

{ #category : 'accessing - ActivityGroup' }
OPUMLStructuredActivityNode >> inActivity: anActivity [
	(sharedGeneralizations at: #ActivityGroup) inActivity: anActivity
]

{ #category : 'accessing - ActivityNode' }
OPUMLStructuredActivityNode >> inGroups [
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
OPUMLStructuredActivityNode >> inInterruptibleRegions [
	^ (sharedGeneralizations at: #ActivityNode) inInterruptibleRegions
]

{ #category : 'accessing - ActivityNode' }
OPUMLStructuredActivityNode >> inInterruptibleRegions: anInterruptibleActivityRegion [
	(sharedGeneralizations at: #ActivityNode) inInterruptibleRegions: anInterruptibleActivityRegion
]

{ #category : 'accessing - ActivityNode' }
OPUMLStructuredActivityNode >> inPartitions [
	^ (sharedGeneralizations at: #ActivityNode) inPartitions
]

{ #category : 'accessing - ActivityNode' }
OPUMLStructuredActivityNode >> inPartitions: anActivityPartition [
	(sharedGeneralizations at: #ActivityNode) inPartitions: anActivityPartition
]

{ #category : 'accessing - ActivityNode' }
OPUMLStructuredActivityNode >> inStructuredNode [
	^ (sharedGeneralizations at: #ActivityNode) inStructuredNode
]

{ #category : 'accessing - ActivityNode' }
OPUMLStructuredActivityNode >> inStructuredNode: aStructuredActivityNode [
	(sharedGeneralizations at: #ActivityNode) inStructuredNode: aStructuredActivityNode
]

{ #category : 'accessing - ActivityNode' }
OPUMLStructuredActivityNode >> incomings [
	^ (sharedGeneralizations at: #ActivityNode) incomings
]

{ #category : 'accessing - ActivityNode' }
OPUMLStructuredActivityNode >> incomings: anActivityEdge [
	(sharedGeneralizations at: #ActivityNode) incomings: anActivityEdge
]

{ #category : 'initialization' }
OPUMLStructuredActivityNode >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #Namespace.
		sharedGeneralizations at: #ActivityGroup.
		sharedGeneralizations at: #Action.
	}
]

{ #category : 'initialization' }
OPUMLStructuredActivityNode >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RedefinableElement put: (OPUMLRedefinableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ActivityNode put: (OPUMLActivityNode newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ExecutableNode put: (OPUMLExecutableNode newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Namespace put: (OPUMLNamespace newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ActivityGroup put: (OPUMLActivityGroup newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Action put: (OPUMLAction newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #StructuredActivityNode put: self.
]

{ #category : 'accessing - Action' }
OPUMLStructuredActivityNode >> inputs [
	"The ordered set of InputPins representing the inputs to the Action."
	self == self identity ifFalse: [ ^ self identity inputs ].
	^ self structuredNodeInputs asArray
]

{ #category : 'accessing - RedefinableElement' }
OPUMLStructuredActivityNode >> isLeaf [
	^ (sharedGeneralizations at: #RedefinableElement) isLeaf
]

{ #category : 'accessing - RedefinableElement' }
OPUMLStructuredActivityNode >> isLeaf: aBoolean [
	(sharedGeneralizations at: #RedefinableElement) isLeaf: aBoolean
]

{ #category : 'accessing - Action' }
OPUMLStructuredActivityNode >> isLocallyReentrant [
	^ (sharedGeneralizations at: #Action) isLocallyReentrant
]

{ #category : 'accessing - Action' }
OPUMLStructuredActivityNode >> isLocallyReentrant: aBoolean [
	(sharedGeneralizations at: #Action) isLocallyReentrant: aBoolean
]

{ #category : 'accessing - Action' }
OPUMLStructuredActivityNode >> localPostconditions [
	^ (sharedGeneralizations at: #Action) localPostconditions
]

{ #category : 'accessing - Action' }
OPUMLStructuredActivityNode >> localPostconditions: aConstraint [
	(sharedGeneralizations at: #Action) localPostconditions: aConstraint
]

{ #category : 'accessing - Action' }
OPUMLStructuredActivityNode >> localPreconditions [
	^ (sharedGeneralizations at: #Action) localPreconditions
]

{ #category : 'accessing - Action' }
OPUMLStructuredActivityNode >> localPreconditions: aConstraint [
	(sharedGeneralizations at: #Action) localPreconditions: aConstraint
]

{ #category : 'accessing - Namespace' }
OPUMLStructuredActivityNode >> members [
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
OPUMLStructuredActivityNode >> mustIsolate [
	"If true, then any object used by an Action within the StructuredActivityNode cannot be accessed by any Action outside the node until the StructuredActivityNode as a whole completes. Any concurrent Actions that would result in accessing such objects are required to have their execution deferred until the completion of the StructuredActivityNode.
"
	^ mustIsolate ifNil: [ mustIsolate := false ]
]

{ #category : 'accessing' }
OPUMLStructuredActivityNode >> mustIsolate: aBoolean [
	"If true, then any object used by an Action within the StructuredActivityNode cannot be accessed by any Action outside the node until the StructuredActivityNode as a whole completes. Any concurrent Actions that would result in accessing such objects are required to have their execution deferred until the completion of the StructuredActivityNode.
"
	mustIsolate := aBoolean
]

{ #category : 'accessing - NamedElement' }
OPUMLStructuredActivityNode >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLStructuredActivityNode >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLStructuredActivityNode >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLStructuredActivityNode >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLStructuredActivityNode >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLStructuredActivityNode >> nodes [
	"The ActivityNodes immediately contained in the StructuredActivityNode."
	^ nodes ifNil: [ nodes := (OPUMLToManyLinks on: self identity opposite: #inStructuredNode:) slotSelector: #nodes; beComposite; yourself ]
]

{ #category : 'accessing' }
OPUMLStructuredActivityNode >> nodes: anActivityNode [
	"The ActivityNodes immediately contained in the StructuredActivityNode."
	self nodes replaceAllWith: anActivityNode
]

{ #category : 'accessing - ActivityNode' }
OPUMLStructuredActivityNode >> outgoings [
	^ (sharedGeneralizations at: #ActivityNode) outgoings
]

{ #category : 'accessing - ActivityNode' }
OPUMLStructuredActivityNode >> outgoings: anActivityEdge [
	(sharedGeneralizations at: #ActivityNode) outgoings: anActivityEdge
]

{ #category : 'accessing - Action' }
OPUMLStructuredActivityNode >> outputs [
	"The ordered set of OutputPins representing outputs from the Action."
	self == self identity ifFalse: [ ^ self identity outputs ].
	^ self structuredNodeOutputs asArray
]

{ #category : 'accessing' }
OPUMLStructuredActivityNode >> ownedElements [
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
OPUMLStructuredActivityNode >> ownedMembers [
	"A collection of NamedElements owned by the Namespace."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedMembers ].
	collectedElements := OrderedCollection new.
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self variables do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Namespace' }
OPUMLStructuredActivityNode >> ownedRules [
	^ (sharedGeneralizations at: #Namespace) ownedRules
]

{ #category : 'accessing - Namespace' }
OPUMLStructuredActivityNode >> ownedRules: aConstraint [
	(sharedGeneralizations at: #Namespace) ownedRules: aConstraint
]

{ #category : 'accessing - Namespace' }
OPUMLStructuredActivityNode >> packageImports [
	^ (sharedGeneralizations at: #Namespace) packageImports
]

{ #category : 'accessing - Namespace' }
OPUMLStructuredActivityNode >> packageImports: aPackageImport [
	(sharedGeneralizations at: #Namespace) packageImports: aPackageImport
]

{ #category : 'accessing - NamedElement' }
OPUMLStructuredActivityNode >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - RedefinableElement' }
OPUMLStructuredActivityNode >> redefinedElements [
	"The RedefinableElement that is being redefined by this element."
	self == self identity ifFalse: [ ^ self identity redefinedElements ].
	^ self redefinedNodes asArray
]

{ #category : 'accessing - ActivityNode' }
OPUMLStructuredActivityNode >> redefinedNodes [
	^ (sharedGeneralizations at: #ActivityNode) redefinedNodes
]

{ #category : 'accessing - ActivityNode' }
OPUMLStructuredActivityNode >> redefinedNodes: anActivityNode [
	(sharedGeneralizations at: #ActivityNode) redefinedNodes: anActivityNode
]

{ #category : 'accessing - RedefinableElement' }
OPUMLStructuredActivityNode >> redefinitionContexts [
	"The contexts that this element may be redefined from."
	self == self identity ifFalse: [ ^ self identity redefinitionContexts ].
	^ #(  )
]

{ #category : 'operations - stubs' }
OPUMLStructuredActivityNode >> sourceNodesStub [
	"Return those ActivityNodes contained immediately within the StructuredActivityNode that may act as sources of edges owned by the StructuredActivityNode."
	
	"{OCL} result = (node->union(input.oclAsType(ActivityNode)->asSet())->
  union(node->select(oclIsKindOf(Action)).oclAsType(Action).output)->asSet())"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLStructuredActivityNode >> structuredNodeInputs [
	"The InputPins owned by the StructuredActivityNode."
	^ structuredNodeInputs ifNil: [ structuredNodeInputs := (OPUMLToManyLinks on: self identity) slotSelector: #structuredNodeInputs; beComposite; yourself ]
]

{ #category : 'accessing' }
OPUMLStructuredActivityNode >> structuredNodeInputs: anInputPin [
	"The InputPins owned by the StructuredActivityNode."
	self structuredNodeInputs replaceAllWith: anInputPin
]

{ #category : 'accessing' }
OPUMLStructuredActivityNode >> structuredNodeOutputs [
	"The OutputPins owned by the StructuredActivityNode."
	^ structuredNodeOutputs ifNil: [ structuredNodeOutputs := (OPUMLToManyLinks on: self identity) slotSelector: #structuredNodeOutputs; beComposite; yourself ]
]

{ #category : 'accessing' }
OPUMLStructuredActivityNode >> structuredNodeOutputs: anOutputPin [
	"The OutputPins owned by the StructuredActivityNode."
	self structuredNodeOutputs replaceAllWith: anOutputPin
]

{ #category : 'accessing - ActivityGroup' }
OPUMLStructuredActivityNode >> subgroups [
	"Other ActivityGroups immediately contained in this ActivityGroup."
	self == self identity ifFalse: [ ^ self identity subgroups ].
	^ #(  )
]

{ #category : 'accessing - ActivityGroup' }
OPUMLStructuredActivityNode >> superGroup [
	"The ActivityGroup immediately containing this ActivityGroup, if it is directly owned by another ActivityGroup."
	self == self identity ifFalse: [ ^ self identity superGroup ].
	^ nil
]

{ #category : 'operations - stubs' }
OPUMLStructuredActivityNode >> targetNodesStub [
	"Return those ActivityNodes contained immediately within the StructuredActivityNode that may act as targets of edges owned by the StructuredActivityNode."
	
	"{OCL} result = (node->union(output.oclAsType(ActivityNode)->asSet())->
  union(node->select(oclIsKindOf(Action)).oclAsType(Action).input)->asSet())"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLStructuredActivityNode >> variables [
	"The Variables defined in the scope of the StructuredActivityNode."
	^ variables ifNil: [ variables := (OPUMLToManyLinks on: self identity opposite: #scope:) slotSelector: #variables; beComposite; beNamespaceMember; yourself ]
]

{ #category : 'accessing' }
OPUMLStructuredActivityNode >> variables: aVariable [
	"The Variables defined in the scope of the StructuredActivityNode."
	self variables replaceAllWith: aVariable
]

{ #category : 'accessing - NamedElement' }
OPUMLStructuredActivityNode >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLStructuredActivityNode >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]
