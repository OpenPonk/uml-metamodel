"
Behavior is a specification of how its context BehavioredClassifier changes state over time. This specification may be either a definition of possible behavior execution or emergent behavior, or a selective illustration of an interesting subset of possible executions. The latter form is typically used for capturing examples, such as a trace of a particular execution.
"
Class {
	#name : 'OPUMLBehavior',
	#superclass : 'OPUMLElement',
	#instVars : [
		'isReentrant',
		'ownedParameters',
		'ownedParameterSets',
		'postconditions',
		'preconditions',
		'specification',
		'redefinedBehaviors'
	],
	#category : 'OpenPonk-UML-Metamodel-CommonBehavior',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'CommonBehavior'
}

{ #category : 'operations - Classifier' }
OPUMLBehavior >> allAttributes [
	^ (sharedGeneralizations at: #Classifier) allAttributes
]

{ #category : 'operations - Classifier' }
OPUMLBehavior >> allParents [
	^ (sharedGeneralizations at: #Classifier) allParents
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> attributes [
	"All of the Properties that are direct (i.e., not inherited or imported) attributes of the Classifier."
	self == self identity ifFalse: [ ^ self identity attributes ].
	^ self ownedAttributes asArray
]

{ #category : 'operations - stubs' }
OPUMLBehavior >> behavioredClassifierStub [
	"The first BehavioredClassifier reached by following the chain of owner relationships from the Behavior, if any."
	
	"spec: {OCL} if from.oclIsKindOf(BehavioredClassifier) then
    from.oclAsType(BehavioredClassifier)
else if from.owner = null then
    null
else
    self.behavioredClassifier(from.owner)
endif
endif
    "
	
	self notYetImplemented

]

{ #category : 'accessing - BehavioredClassifier' }
OPUMLBehavior >> classifierBehavior [
	^ (sharedGeneralizations at: #BehavioredClassifier) classifierBehavior
]

{ #category : 'accessing - BehavioredClassifier' }
OPUMLBehavior >> classifierBehavior: aBehavior [
	(sharedGeneralizations at: #BehavioredClassifier) classifierBehavior: aBehavior
]

{ #category : 'accessing - NamedElement' }
OPUMLBehavior >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLBehavior >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> collaborationUses [
	^ (sharedGeneralizations at: #Classifier) collaborationUses
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> collaborationUses: aCollaborationUse [
	(sharedGeneralizations at: #Classifier) collaborationUses: aCollaborationUse
]

{ #category : 'accessing' }
OPUMLBehavior >> context [
	"The BehavioredClassifier that is the context for the execution of the Behavior. A Behavior that is directly owned as a nestedClassifier does not have a context. Otherwise, to determine the context of a Behavior, find the first BehavioredClassifier reached by following the chain of owner relationships from the Behavior, if any. If there is such a BehavioredClassifier, then it is the context, unless it is itself a Behavior with a non-empty context, in which case that is also the context for the original Behavior. For example, following this algorithm, the context of an entry Behavior in a StateMachine is the BehavioredClassifier that owns the StateMachine. The features of the context BehavioredClassifier as well as the Elements visible to the context Classifier are visible to the Behavior."
	^ nil
]

{ #category : 'operations - stubs' }
OPUMLBehavior >> contextStub [
	"A Behavior that is directly owned as a nestedClassifier does not have a context. Otherwise, to determine the context of a Behavior, find the first BehavioredClassifier reached by following the chain of owner relationships from the Behavior, if any. If there is such a BehavioredClassifier, then it is the context, unless it is itself a Behavior with a non-empty context, in which case that is also the context for the original Behavior. "
	
	"{OCL} result = (if nestingClass <> null then
    null
else
    let b:BehavioredClassifier = self.behavioredClassifier(self.owner) in
    if b.oclIsKindOf(Behavior) and b.oclAsType(Behavior)._'context' <> null then 
        b.oclAsType(Behavior)._'context'
    else 
        b 
    endif
endif
        )"
	
	self notYetImplemented

]

{ #category : 'accessing - Namespace' }
OPUMLBehavior >> elementImports [
	^ (sharedGeneralizations at: #Namespace) elementImports
]

{ #category : 'accessing - Namespace' }
OPUMLBehavior >> elementImports: anElementImport [
	(sharedGeneralizations at: #Namespace) elementImports: anElementImport
]

{ #category : 'accessing - Class' }
OPUMLBehavior >> extensions [
	^ (sharedGeneralizations at: #Class) extensions
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> features [
	"Specifies each Feature directly defined in the classifier. Note that there may be members of the Classifier that are of the type Feature but are not included, e.g., inherited features."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity features ].
	collectedElements := OrderedCollection new.
	self ownedAttributes do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedConnectors do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedOperations do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedReceptions do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'operations - Classifier' }
OPUMLBehavior >> general [
	^ (sharedGeneralizations at: #Classifier) general
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> generalizations [
	^ (sharedGeneralizations at: #Classifier) generalizations
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> generalizations: aGeneralization [
	(sharedGeneralizations at: #Classifier) generalizations: aGeneralization
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> generals [
	^ (sharedGeneralizations at: #Classifier) generals
]

{ #category : 'accessing - Namespace' }
OPUMLBehavior >> importedMembers [
	^ (sharedGeneralizations at: #Namespace) importedMembers
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> inheritedMembers [
	^ (sharedGeneralizations at: #Classifier) inheritedMembers
]

{ #category : 'initialization' }
OPUMLBehavior >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #Class.
	}
]

{ #category : 'initialization' }
OPUMLBehavior >> initializeSharedGeneralizations [
	sharedGeneralizations at: #ParameterableElement put: (OPUMLParameterableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #PackageableElement put: (OPUMLPackageableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Namespace put: (OPUMLNamespace newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Type put: (OPUMLType newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #TemplateableElement put: (OPUMLTemplateableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RedefinableElement put: (OPUMLRedefinableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Classifier put: (OPUMLClassifier newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #StructuredClassifier put: (OPUMLStructuredClassifier newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #BehavioredClassifier put: (OPUMLBehavioredClassifier newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #EncapsulatedClassifier put: (OPUMLEncapsulatedClassifier newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Class put: (OPUMLClass newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Behavior put: self.
]

{ #category : 'operations - stubs' }
OPUMLBehavior >> inputParametersStub [
	"The in and inout ownedParameters of the Behavior."
	
	"{OCL} result = (ownedParameter->select(direction=ParameterDirectionKind::_'in' or direction=ParameterDirectionKind::inout))"
	
	self notYetImplemented

]

{ #category : 'accessing - BehavioredClassifier' }
OPUMLBehavior >> interfaceRealizations [
	^ (sharedGeneralizations at: #BehavioredClassifier) interfaceRealizations
]

{ #category : 'accessing - BehavioredClassifier' }
OPUMLBehavior >> interfaceRealizations: anInterfaceRealization [
	(sharedGeneralizations at: #BehavioredClassifier) interfaceRealizations: anInterfaceRealization
]

{ #category : 'accessing - Class' }
OPUMLBehavior >> isAbstract [
	^ (sharedGeneralizations at: #Class) isAbstract
]

{ #category : 'accessing - Class' }
OPUMLBehavior >> isAbstract: aBoolean [
	(sharedGeneralizations at: #Class) isAbstract: aBoolean
]

{ #category : 'accessing - Class' }
OPUMLBehavior >> isActive [
	^ (sharedGeneralizations at: #Class) isActive
]

{ #category : 'accessing - Class' }
OPUMLBehavior >> isActive: aBoolean [
	(sharedGeneralizations at: #Class) isActive: aBoolean
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> isFinalSpecialization [
	^ (sharedGeneralizations at: #Classifier) isFinalSpecialization
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> isFinalSpecialization: aBoolean [
	(sharedGeneralizations at: #Classifier) isFinalSpecialization: aBoolean
]

{ #category : 'accessing - RedefinableElement' }
OPUMLBehavior >> isLeaf [
	^ (sharedGeneralizations at: #RedefinableElement) isLeaf
]

{ #category : 'accessing - RedefinableElement' }
OPUMLBehavior >> isLeaf: aBoolean [
	(sharedGeneralizations at: #RedefinableElement) isLeaf: aBoolean
]

{ #category : 'accessing' }
OPUMLBehavior >> isReentrant [
	"Tells whether the Behavior can be invoked while it is still executing from a previous invocation."
	^ isReentrant ifNil: [ isReentrant := true ]
]

{ #category : 'accessing' }
OPUMLBehavior >> isReentrant: aBoolean [
	"Tells whether the Behavior can be invoked while it is still executing from a previous invocation."
	isReentrant := aBoolean
]

{ #category : 'accessing - Namespace' }
OPUMLBehavior >> members [
	"A collection of NamedElements identifiable within the Namespace, either by being owned or by being introduced by importing or inheritance."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity members ].
	collectedElements := OrderedCollection new.
	self importedMembers do: [ :each | collectedElements addIfNotPresent: each ].
	self inheritedMembers do: [ :each | collectedElements addIfNotPresent: each ].
	self nestedClassifiers do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedAttributes do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedBehaviors do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedConnectors do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedOperations do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameterSets do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameters do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedReceptions do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedUseCases do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - NamedElement' }
OPUMLBehavior >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLBehavior >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLBehavior >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLBehavior >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLBehavior >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing - Class' }
OPUMLBehavior >> nestedClassifiers [
	^ (sharedGeneralizations at: #Class) nestedClassifiers
]

{ #category : 'accessing - Class' }
OPUMLBehavior >> nestedClassifiers: aClassifier [
	(sharedGeneralizations at: #Class) nestedClassifiers: aClassifier
]

{ #category : 'operations - stubs' }
OPUMLBehavior >> outputParametersStub [
	"The out, inout and return ownedParameters."
	
	"{OCL} result = (ownedParameter->select(direction=ParameterDirectionKind::out or direction=ParameterDirectionKind::inout or direction=ParameterDirectionKind::return))"
	
	self notYetImplemented

]

{ #category : 'accessing - Class' }
OPUMLBehavior >> ownedAttributes [
	^ (sharedGeneralizations at: #Class) ownedAttributes
]

{ #category : 'accessing - Class' }
OPUMLBehavior >> ownedAttributes: aProperty [
	(sharedGeneralizations at: #Class) ownedAttributes: aProperty
]

{ #category : 'accessing - BehavioredClassifier' }
OPUMLBehavior >> ownedBehaviors [
	^ (sharedGeneralizations at: #BehavioredClassifier) ownedBehaviors
]

{ #category : 'accessing - BehavioredClassifier' }
OPUMLBehavior >> ownedBehaviors: aBehavior [
	(sharedGeneralizations at: #BehavioredClassifier) ownedBehaviors: aBehavior
]

{ #category : 'accessing - StructuredClassifier' }
OPUMLBehavior >> ownedConnectors [
	^ (sharedGeneralizations at: #StructuredClassifier) ownedConnectors
]

{ #category : 'accessing - StructuredClassifier' }
OPUMLBehavior >> ownedConnectors: aConnector [
	(sharedGeneralizations at: #StructuredClassifier) ownedConnectors: aConnector
]

{ #category : 'accessing' }
OPUMLBehavior >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self collaborationUses do: [ :each | collectedElements addIfNotPresent: each ].
	self elementImports do: [ :each | collectedElements addIfNotPresent: each ].
	self generalizations do: [ :each | collectedElements addIfNotPresent: each ].
	self interfaceRealizations do: [ :each | collectedElements addIfNotPresent: each ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self nestedClassifiers do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedAttributes do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedBehaviors do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedConnectors do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedOperations do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameterSets do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameters do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedReceptions do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedTemplateSignature ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedUseCases do: [ :each | collectedElements addIfNotPresent: each ].
	self packageImports do: [ :each | collectedElements addIfNotPresent: each ].
	self substitutions do: [ :each | collectedElements addIfNotPresent: each ].
	self templateBindings do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Namespace' }
OPUMLBehavior >> ownedMembers [
	"A collection of NamedElements owned by the Namespace."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedMembers ].
	collectedElements := OrderedCollection new.
	self nestedClassifiers do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedAttributes do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedBehaviors do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedConnectors do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedOperations do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameterSets do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameters do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedReceptions do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedUseCases do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Class' }
OPUMLBehavior >> ownedOperations [
	^ (sharedGeneralizations at: #Class) ownedOperations
]

{ #category : 'accessing - Class' }
OPUMLBehavior >> ownedOperations: anOperation [
	(sharedGeneralizations at: #Class) ownedOperations: anOperation
]

{ #category : 'accessing' }
OPUMLBehavior >> ownedParameterSets [
	"The ParameterSets owned by this Behavior."
	^ ownedParameterSets ifNil: [ ownedParameterSets := (OPUMLToManyLinks on: self identity) slotSelector: #ownedParameterSets; beComposite; beNamespaceMember; yourself ]
]

{ #category : 'accessing' }
OPUMLBehavior >> ownedParameterSets: aParameterSet [
	"The ParameterSets owned by this Behavior."
	self ownedParameterSets replaceAllWith: aParameterSet
]

{ #category : 'accessing' }
OPUMLBehavior >> ownedParameters [
	"References a list of Parameters to the Behavior which describes the order and type of arguments that can be given when the Behavior is invoked and of the values which will be returned when the Behavior completes its execution."
	^ ownedParameters ifNil: [ ownedParameters := (OPUMLToManyLinks on: self identity) slotSelector: #ownedParameters; beComposite; beNamespaceMember; yourself ]
]

{ #category : 'accessing' }
OPUMLBehavior >> ownedParameters: aParameter [
	"References a list of Parameters to the Behavior which describes the order and type of arguments that can be given when the Behavior is invoked and of the values which will be returned when the Behavior completes its execution."
	self ownedParameters replaceAllWith: aParameter
]

{ #category : 'accessing - EncapsulatedClassifier' }
OPUMLBehavior >> ownedPorts [
	^ (sharedGeneralizations at: #EncapsulatedClassifier) ownedPorts
]

{ #category : 'accessing - Class' }
OPUMLBehavior >> ownedReceptions [
	^ (sharedGeneralizations at: #Class) ownedReceptions
]

{ #category : 'accessing - Class' }
OPUMLBehavior >> ownedReceptions: aReception [
	(sharedGeneralizations at: #Class) ownedReceptions: aReception
]

{ #category : 'accessing - Namespace' }
OPUMLBehavior >> ownedRules [
	^ (sharedGeneralizations at: #Namespace) ownedRules
]

{ #category : 'accessing - Namespace' }
OPUMLBehavior >> ownedRules: aConstraint [
	(sharedGeneralizations at: #Namespace) ownedRules: aConstraint
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> ownedTemplateSignature [
	^ (sharedGeneralizations at: #Classifier) ownedTemplateSignature
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> ownedTemplateSignature: aRedefinableTemplateSignature [
	(sharedGeneralizations at: #Classifier) ownedTemplateSignature: aRedefinableTemplateSignature
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> ownedUseCases [
	^ (sharedGeneralizations at: #Classifier) ownedUseCases
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> ownedUseCases: anUseCase [
	(sharedGeneralizations at: #Classifier) ownedUseCases: anUseCase
]

{ #category : 'accessing - ParameterableElement' }
OPUMLBehavior >> owningTemplateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) owningTemplateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLBehavior >> owningTemplateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) owningTemplateParameter: aTemplateParameter
]

{ #category : 'accessing - Type' }
OPUMLBehavior >> package [
	^ (sharedGeneralizations at: #Type) package
]

{ #category : 'accessing - Type' }
OPUMLBehavior >> package: aPackage [
	(sharedGeneralizations at: #Type) package: aPackage
]

{ #category : 'accessing - Namespace' }
OPUMLBehavior >> packageImports [
	^ (sharedGeneralizations at: #Namespace) packageImports
]

{ #category : 'accessing - Namespace' }
OPUMLBehavior >> packageImports: aPackageImport [
	(sharedGeneralizations at: #Namespace) packageImports: aPackageImport
]

{ #category : 'operations - Classifier' }
OPUMLBehavior >> parents [
	^ (sharedGeneralizations at: #Classifier) parents
]

{ #category : 'accessing - StructuredClassifier' }
OPUMLBehavior >> parts [
	^ (sharedGeneralizations at: #StructuredClassifier) parts
]

{ #category : 'accessing' }
OPUMLBehavior >> postconditions [
	"An optional set of Constraints specifying what is fulfilled after the execution of the Behavior is completed, if its precondition was fulfilled before its invocation."
	^ postconditions ifNil: [ postconditions := (OPUMLToManyLinks on: self identity) slotSelector: #postconditions; beComposite; beNamespaceMember; supersetSelectors: #( #ownedRules ); yourself ]
]

{ #category : 'accessing' }
OPUMLBehavior >> postconditions: aConstraint [
	"An optional set of Constraints specifying what is fulfilled after the execution of the Behavior is completed, if its precondition was fulfilled before its invocation."
	self postconditions replaceAllWith: aConstraint
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> powertypeExtents [
	^ (sharedGeneralizations at: #Classifier) powertypeExtents
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> powertypeExtents: aGeneralizationSet [
	(sharedGeneralizations at: #Classifier) powertypeExtents: aGeneralizationSet
]

{ #category : 'accessing' }
OPUMLBehavior >> preconditions [
	"An optional set of Constraints specifying what must be fulfilled before the Behavior is invoked."
	^ preconditions ifNil: [ preconditions := (OPUMLToManyLinks on: self identity) slotSelector: #preconditions; beComposite; beNamespaceMember; supersetSelectors: #( #ownedRules ); yourself ]
]

{ #category : 'accessing' }
OPUMLBehavior >> preconditions: aConstraint [
	"An optional set of Constraints specifying what must be fulfilled before the Behavior is invoked."
	self preconditions replaceAllWith: aConstraint
]

{ #category : 'accessing - NamedElement' }
OPUMLBehavior >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing' }
OPUMLBehavior >> redefinedBehaviors [
	"References the Behavior that this Behavior redefines. A subtype of Behavior may redefine any other subtype of Behavior. If the Behavior implements a BehavioralFeature, it replaces the redefined Behavior. If the Behavior is a classifierBehavior, it extends the redefined Behavior."
	^ redefinedBehaviors ifNil: [ redefinedBehaviors := (OPUMLToManyLinks on: self identity) supersetSelectors: #( #redefinedClassifiers ); yourself ]
]

{ #category : 'accessing' }
OPUMLBehavior >> redefinedBehaviors: aBehavior [
	"References the Behavior that this Behavior redefines. A subtype of Behavior may redefine any other subtype of Behavior. If the Behavior implements a BehavioralFeature, it replaces the redefined Behavior. If the Behavior is a classifierBehavior, it extends the redefined Behavior."
	self redefinedBehaviors replaceAllWith: aBehavior
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> redefinedClassifiers [
	^ (sharedGeneralizations at: #Classifier) redefinedClassifiers
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> redefinedClassifiers: aClassifier [
	(sharedGeneralizations at: #Classifier) redefinedClassifiers: aClassifier
]

{ #category : 'accessing - RedefinableElement' }
OPUMLBehavior >> redefinedElements [
	"The RedefinableElement that is being redefined by this element."
	self == self identity ifFalse: [ ^ self identity redefinedElements ].
	^ self redefinedClassifiers asArray
]

{ #category : 'accessing - RedefinableElement' }
OPUMLBehavior >> redefinitionContexts [
	"The contexts that this element may be redefined from."
	self == self identity ifFalse: [ ^ self identity redefinitionContexts ].
	^ self context ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> representation [
	^ (sharedGeneralizations at: #Classifier) representation
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> representation: aCollaborationUse [
	(sharedGeneralizations at: #Classifier) representation: aCollaborationUse
]

{ #category : 'accessing - StructuredClassifier' }
OPUMLBehavior >> roles [
	"The roles that instances may play in this StructuredClassifier."
	self == self identity ifFalse: [ ^ self identity roles ].
	^ self ownedAttributes asArray
]

{ #category : 'accessing' }
OPUMLBehavior >> specification [
	"Designates a BehavioralFeature that the Behavior implements. The BehavioralFeature must be owned by the BehavioredClassifier that owns the Behavior or be inherited by it. The Parameters of the BehavioralFeature and the implementing Behavior must match. A Behavior does not need to have a specification, in which case it either is the classifierBehavior of a BehavioredClassifier or it can only be invoked by another Behavior of the Classifier."
	^ specification
]

{ #category : 'accessing' }
OPUMLBehavior >> specification: aBehavioralFeature [
	"Designates a BehavioralFeature that the Behavior implements. The BehavioralFeature must be owned by the BehavioredClassifier that owns the Behavior or be inherited by it. The Parameters of the BehavioralFeature and the implementing Behavior must match. A Behavior does not need to have a specification, in which case it either is the classifierBehavior of a BehavioredClassifier or it can only be invoked by another Behavior of the Classifier."
	| anOldSpecification |
	anOldSpecification := specification.
	specification := aBehavioralFeature.
	(OPUMLToOneLink on: self identity slot: #specification:)
		oppositeToMany: #methods;
		updateFrom: anOldSpecification to: specification
]

{ #category : 'subsetting' }
OPUMLBehavior >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #collaborationUses ifTrue: [ ^ #( #representation: ) ].
	aSlotSelector == #ownedBehaviors ifTrue: [ ^ #( #classifierBehavior: ) ].
	aSlotSelector == #ownedRules ifTrue: [ ^ #( #postconditions #preconditions ) ].
	aSlotSelector == #redefinedClassifiers ifTrue: [ ^ #( #redefinedBehaviors ) ].
	aSlotSelector == #templateParameter: ifTrue: [ ^ #( #owningTemplateParameter: ) ].
	^ #(  )
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> substitutions [
	^ (sharedGeneralizations at: #Classifier) substitutions
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> substitutions: aSubstitution [
	(sharedGeneralizations at: #Classifier) substitutions: aSubstitution
]

{ #category : 'accessing - Class' }
OPUMLBehavior >> superClasses [
	^ (sharedGeneralizations at: #Class) superClasses
]

{ #category : 'accessing - TemplateableElement' }
OPUMLBehavior >> templateBindings [
	^ (sharedGeneralizations at: #TemplateableElement) templateBindings
]

{ #category : 'accessing - TemplateableElement' }
OPUMLBehavior >> templateBindings: aTemplateBinding [
	(sharedGeneralizations at: #TemplateableElement) templateBindings: aTemplateBinding
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> templateParameter [
	^ (sharedGeneralizations at: #Classifier) templateParameter
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> templateParameter: aClassifierTemplateParameter [
	(sharedGeneralizations at: #Classifier) templateParameter: aClassifierTemplateParameter
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> useCases [
	^ (sharedGeneralizations at: #Classifier) useCases
]

{ #category : 'accessing - Classifier' }
OPUMLBehavior >> useCases: anUseCase [
	(sharedGeneralizations at: #Classifier) useCases: anUseCase
]

{ #category : 'accessing - PackageableElement' }
OPUMLBehavior >> visibility [
	^ (sharedGeneralizations at: #PackageableElement) visibility
]

{ #category : 'accessing - PackageableElement' }
OPUMLBehavior >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #PackageableElement) visibility: aVisibilityKind
]
